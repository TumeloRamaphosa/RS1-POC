// RDGM Discord bot — events, signups, leaderboard
// Env: DISCORD_TOKEN, DISCORD_CLIENT_ID, DISCORD_GUILD_ID (in /etc/rdgm.env on the VM)
const fs = require('fs');
const path = require('path');
const {
  Client, GatewayIntentBits, REST, Routes,
  SlashCommandBuilder, PermissionsBitField,
} = require('discord.js');

const TOKEN = process.env.DISCORD_TOKEN;
const CLIENT_ID = process.env.DISCORD_CLIENT_ID;
const GUILD_ID = process.env.DISCORD_GUILD_ID;
const DB = path.join(process.env.RDGM_DATA_DIR || __dirname, 'rdgm.json');

let data = { events: [], signups: {}, wins: {} };
try { data = JSON.parse(fs.readFileSync(DB, 'utf8')); } catch {}
const save = () => fs.writeFileSync(DB, JSON.stringify(data, null, 2));

const commands = [
  new SlashCommandBuilder()
    .setName('event')
    .setDescription('Create an event')
    .addStringOption(o => o.setName('name').setDescription('Event name').setRequired(true))
    .addStringOption(o => o.setName('time').setDescription('When, e.g. "tonight 20:00 GMT"').setRequired(true))
    .addIntegerOption(o => o.setName('cap').setDescription('Max players (default 32)')),
  new SlashCommandBuilder().setName('events').setDescription('List upcoming events'),
  new SlashCommandBuilder().setName('signup')
    .setDescription('Sign up for an event')
    .addIntegerOption(o => o.setName('id').setDescription('Event ID').setRequired(true)),
  new SlashCommandBuilder().setName('leaderboard').setDescription('Player leaderboard'),
].map(c => c.toJSON());

const client = new Client({
  intents: [GatewayIntentBits.Guilds, GatewayIntentBits.GuildMessages],
});

client.on('ready', async () => {
  console.log(`RDGM bot online as ${client.user.tag}`);
  const rest = new REST().setToken(TOKEN);
  await rest.put(Routes.applicationGuildCommands(CLIENT_ID, GUILD_ID), { body: commands });
  console.log('Slash commands registered');
});

function fmtEvent(e, i) {
  return `**#${i + 1} — ${e.name}**\n ⏰ ${e.time}  ·  👥 ${e.signups.length}/${e.cap}  ·  id: ${i + 1}`;
}

client.on('interactionCreate', async (ix) => {
  try {
    if (!ix.isChatInputCommand()) return;
    const user = ix.user.username;

    if (ix.commandName === 'event') {
      data.events.push({
        name: ix.options.getString('name'),
        time: ix.options.getString('time'),
        cap: ix.options.getInteger('cap') || 32,
        owner: user,
        signups: [],
      });
      save();
      await ix.reply(`✅ Event created!\n${fmtEvent(data.events.at(-1), data.events.length - 1)}`);
    } else if (ix.commandName === 'events') {
      const list = data.events.map(fmtEvent).join('\n') || '_No events yet — use /event_';
      await ix.reply(`📌 **Upcoming events**\n${list}`);
    } else if (ix.commandName === 'signup') {
      const i = ix.options.getInteger('id') - 1;
      const e = data.events[i];
      if (!e) return void (await ix.reply({ content: '❌ No such event', ephemeral: true }));
      if (e.signups.includes(user)) return void (await ix.reply({ content: '⚠️ Already signed up', ephemeral: true }));
      if (e.signups.length >= e.cap) return void (await ix.reply({ content: '❌ Event full', ephemeral: true }));
      e.signups.push(user);
      save();
      await ix.reply(`🎟️ **${user}** signed up for **${e.name}** (${e.signups.length}/${e.cap})`);
    } else if (ix.commandName === 'leaderboard') {
      const rows = Object.entries(data.wins).sort((a, b) => b[1] - a[1]).slice(0, 10)
        .map(([u, w], r) => `${r + 1}. **${u}** — ${w} wins`).join('\n');
      await ix.reply(`🏆 **Leaderboard**\n${rows || '_No wins recorded yet_'}`);
    }
  } catch (err) {
    console.error(err);
    try { await ix.reply({ content: '💥 Bot error, check server-status', ephemeral: true }); } catch {}
  }
});

// Ops: record a win — message the bot "win @player" in #tournament-hq
client.on('messageCreate', async (m) => {
  if (m.author.bot) return;
  const w = m.content.match(/^win\s+@?(\S+)/i);
  if (w && m.member && m.member.permissions.has(PermissionsBitField.Flags.ManageEvents)) {
    data.wins[w[1]] = (data.wins[w[1]] || 0) + 1;
    save();
    await m.channel.send(`🏆 Win recorded for **${w[1]}** (${data.wins[w[1]]} total)`);
  }
});

if (!TOKEN || !CLIENT_ID || !GUILD_ID) {
  console.error('Missing DISCORD_TOKEN / DISCORD_CLIENT_ID / DISCORD_GUILD_ID');
  process.exit(1);
}
client.login(TOKEN);
