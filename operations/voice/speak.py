import ctypes as c,sys,wave,espeakng_loader as loader
engine=loader.load_library()
rate=engine.espeak_Initialize(2,0,loader.get_data_path().encode(),0)
assert rate>0
frames=[]
@c.CFUNCTYPE(c.c_int,c.c_void_p,c.c_int,c.c_void_p)
def capture(data,n,events):
    if data and n: frames.append(c.string_at(data,n*2))
    return 0
engine.espeak_SetSynthCallback(capture)
engine.espeak_SetVoiceByName(b'en-gb')
engine.espeak_SetParameter(1,156,0)
msg=sys.stdin.read().split('session_id:')[0].strip().encode()
assert msg and engine.espeak_Synth(msg,len(msg)+1,0,1,0,1,None,None)==0
engine.espeak_Synchronize()
assert frames
with wave.open(sys.argv[1],'wb') as out:
    out.setparams((1,2,rate,0,'NONE','NONE'))
    out.writeframes(b''.join(frames))
