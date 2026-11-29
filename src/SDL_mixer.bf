// Generated from SDL_mixer 3.2.4 C headers by tools/GenerateBindings.cpp.
// Do not edit by hand. Source: https://github.com/libsdl-org/SDL_mixer/tree/release-3.2.4
using System;

namespace SDL3
{
public typealias MIX_GroupMixCallback = function [CallingConvention(.Cdecl)] void(void*arg0, MIX_Group*arg1, SDL_AudioSpec*arg2, float*arg3, int32 arg4);
public typealias MIX_PostMixCallback = function [CallingConvention(.Cdecl)] void(void*arg0, MIX_Mixer*arg1, SDL_AudioSpec*arg2, float*arg3, int32 arg4);
public typealias MIX_TrackMixCallback = function [CallingConvention(.Cdecl)] void(void*arg0, MIX_Track*arg1, SDL_AudioSpec*arg2, float*arg3, int32 arg4);
public typealias MIX_TrackStoppedCallback = function [CallingConvention(.Cdecl)] void(void*arg0, MIX_Track*arg1);

public struct MIX_Audio;
public struct MIX_AudioDecoder;
public struct MIX_Group;
public struct MIX_Mixer;
public struct MIX_Track;

[CRepr]
public struct MIX_Point3D
{
	public float x;
	public float y;
	public float z;
}

[CRepr]
public struct MIX_StereoGains
{
	public float left;
	public float right;
}

public static class MIX
{
	public const int64 MIX_DURATION_INFINITE = -2;
	public const int64 MIX_DURATION_UNKNOWN = -1;
	public const String MIX_PROP_AUDIO_DECODER_STRING = "SDL_mixer.audio.decoder";
	public const String MIX_PROP_AUDIO_LOAD_CLOSEIO_BOOLEAN = "SDL_mixer.audio.load.closeio";
	public const String MIX_PROP_AUDIO_LOAD_IGNORE_LOOPS_BOOLEAN = "SDL_mixer.audio.load.ignore_loops";
	public const String MIX_PROP_AUDIO_LOAD_IOSTREAM_POINTER = "SDL_mixer.audio.load.iostream";
	public const String MIX_PROP_AUDIO_LOAD_PREDECODE_BOOLEAN = "SDL_mixer.audio.load.predecode";
	public const String MIX_PROP_AUDIO_LOAD_PREFERRED_MIXER_POINTER = "SDL_mixer.audio.load.preferred_mixer";
	public const String MIX_PROP_AUDIO_LOAD_SKIP_METADATA_TAGS_BOOLEAN = "SDL_mixer.audio.load.skip_metadata_tags";
	public const String MIX_PROP_METADATA_ALBUM_STRING = "SDL_mixer.metadata.album";
	public const String MIX_PROP_METADATA_ARTIST_STRING = "SDL_mixer.metadata.artist";
	public const String MIX_PROP_METADATA_COPYRIGHT_STRING = "SDL_mixer.metadata.copyright";
	public const String MIX_PROP_METADATA_DURATION_FRAMES_NUMBER = "SDL_mixer.metadata.duration_frames";
	public const String MIX_PROP_METADATA_DURATION_INFINITE_BOOLEAN = "SDL_mixer.metadata.duration_infinite";
	public const String MIX_PROP_METADATA_TITLE_STRING = "SDL_mixer.metadata.title";
	public const String MIX_PROP_METADATA_TOTAL_TRACKS_NUMBER = "SDL_mixer.metadata.total_tracks";
	public const String MIX_PROP_METADATA_TRACK_NUMBER = "SDL_mixer.metadata.track";
	public const String MIX_PROP_METADATA_YEAR_NUMBER = "SDL_mixer.metadata.year";
	public const String MIX_PROP_MIXER_DEVICE_NUMBER = "SDL_mixer.mixer.device";
	public const String MIX_PROP_PLAY_APPEND_SILENCE_FRAMES_NUMBER = "SDL_mixer.play.append_silence_frames";
	public const String MIX_PROP_PLAY_APPEND_SILENCE_MILLISECONDS_NUMBER = "SDL_mixer.play.append_silence_milliseconds";
	public const String MIX_PROP_PLAY_FADE_IN_FRAMES_NUMBER = "SDL_mixer.play.fade_in_frames";
	public const String MIX_PROP_PLAY_FADE_IN_MILLISECONDS_NUMBER = "SDL_mixer.play.fade_in_milliseconds";
	public const String MIX_PROP_PLAY_FADE_IN_START_GAIN_FLOAT = "SDL_mixer.play.fade_in_start_gain";
	public const String MIX_PROP_PLAY_HALT_WHEN_EXHAUSTED_BOOLEAN = "SDL_mixer.play.halt_when_exhausted";
	public const String MIX_PROP_PLAY_LOOPS_NUMBER = "SDL_mixer.play.loops";
	public const String MIX_PROP_PLAY_LOOP_START_FRAME_NUMBER = "SDL_mixer.play.loop_start_frame";
	public const String MIX_PROP_PLAY_LOOP_START_MILLISECOND_NUMBER = "SDL_mixer.play.loop_start_millisecond";
	public const String MIX_PROP_PLAY_MAX_FRAME_NUMBER = "SDL_mixer.play.max_frame";
	public const String MIX_PROP_PLAY_MAX_MILLISECONDS_NUMBER = "SDL_mixer.play.max_milliseconds";
	public const String MIX_PROP_PLAY_START_FRAME_NUMBER = "SDL_mixer.play.start_frame";
	public const String MIX_PROP_PLAY_START_MILLISECOND_NUMBER = "SDL_mixer.play.start_millisecond";
	public const String MIX_PROP_PLAY_START_ORDER_NUMBER = "SDL_mixer.play.start_order";
	public const int32 SDL_MIXER_MAJOR_VERSION = 3;
	public const int32 SDL_MIXER_MICRO_VERSION = 4;
	public const int32 SDL_MIXER_MINOR_VERSION = 2;
	public const int32 SDL_MIXER_VERSION = 3002004;

	[CLink, CallingConvention(.Cdecl)]
	public static extern Sint64 MIX_AudioFramesToMS(MIX_Audio*audio, Sint64 frames);
	[CLink, CallingConvention(.Cdecl)]
	public static extern Sint64 MIX_AudioMSToFrames(MIX_Audio*audio, Sint64 ms);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_AudioDecoder* MIX_CreateAudioDecoder(char8*path, SDL_PropertiesID props);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_AudioDecoder* MIX_CreateAudioDecoder_IO(SDL_IOStream*io, bool closeio, SDL_PropertiesID props);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Group* MIX_CreateGroup(MIX_Mixer*mixer);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Mixer* MIX_CreateMixer(SDL_AudioSpec*spec);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Mixer* MIX_CreateMixerDevice(SDL_AudioDeviceID devid, SDL_AudioSpec*spec);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Audio* MIX_CreateSineWaveAudio(MIX_Mixer*mixer, int32 hz, float amplitude, Sint64 ms);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Track* MIX_CreateTrack(MIX_Mixer*mixer);
	[CLink, CallingConvention(.Cdecl)]
	public static extern int32 MIX_DecodeAudio(MIX_AudioDecoder*audiodecoder, void*buffer, int32 buflen, SDL_AudioSpec*spec);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void MIX_DestroyAudio(MIX_Audio*audio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void MIX_DestroyAudioDecoder(MIX_AudioDecoder*audiodecoder);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void MIX_DestroyGroup(MIX_Group*group);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void MIX_DestroyMixer(MIX_Mixer*mixer);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void MIX_DestroyTrack(MIX_Track*track);
	[CLink, CallingConvention(.Cdecl)]
	public static extern Sint64 MIX_FramesToMS(int32 sample_rate, Sint64 frames);
	[CLink, CallingConvention(.Cdecl)]
	public static extern int32 MIX_Generate(MIX_Mixer*mixer, void*buffer, int32 buflen);
	[CLink, CallingConvention(.Cdecl)]
	public static extern char8* MIX_GetAudioDecoder(int32 index);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_GetAudioDecoderFormat(MIX_AudioDecoder*audiodecoder, SDL_AudioSpec*spec);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_PropertiesID MIX_GetAudioDecoderProperties(MIX_AudioDecoder*audiodecoder);
	[CLink, CallingConvention(.Cdecl)]
	public static extern Sint64 MIX_GetAudioDuration(MIX_Audio*audio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_GetAudioFormat(MIX_Audio*audio, SDL_AudioSpec*spec);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_PropertiesID MIX_GetAudioProperties(MIX_Audio*audio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Mixer* MIX_GetGroupMixer(MIX_Group*group);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_PropertiesID MIX_GetGroupProperties(MIX_Group*group);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_GetMixerFormat(MIX_Mixer*mixer, SDL_AudioSpec*spec);
	[CLink, CallingConvention(.Cdecl)]
	public static extern float MIX_GetMixerFrequencyRatio(MIX_Mixer*mixer);
	[CLink, CallingConvention(.Cdecl)]
	public static extern float MIX_GetMixerGain(MIX_Mixer*mixer);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_PropertiesID MIX_GetMixerProperties(MIX_Mixer*mixer);
	[CLink, CallingConvention(.Cdecl)]
	public static extern int32 MIX_GetNumAudioDecoders();
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Track** MIX_GetTaggedTracks(MIX_Mixer*mixer, char8*tag, int32*count);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_GetTrack3DPosition(MIX_Track*track, MIX_Point3D*position);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Audio* MIX_GetTrackAudio(MIX_Track*track);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_AudioStream* MIX_GetTrackAudioStream(MIX_Track*track);
	[CLink, CallingConvention(.Cdecl)]
	public static extern Sint64 MIX_GetTrackFadeFrames(MIX_Track*track);
	[CLink, CallingConvention(.Cdecl)]
	public static extern float MIX_GetTrackFrequencyRatio(MIX_Track*track);
	[CLink, CallingConvention(.Cdecl)]
	public static extern float MIX_GetTrackGain(MIX_Track*track);
	[CLink, CallingConvention(.Cdecl)]
	public static extern int32 MIX_GetTrackLoops(MIX_Track*track);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Mixer* MIX_GetTrackMixer(MIX_Track*track);
	[CLink, CallingConvention(.Cdecl)]
	public static extern Sint64 MIX_GetTrackPlaybackPosition(MIX_Track*track);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_PropertiesID MIX_GetTrackProperties(MIX_Track*track);
	[CLink, CallingConvention(.Cdecl)]
	public static extern Sint64 MIX_GetTrackRemaining(MIX_Track*track);
	[CLink, CallingConvention(.Cdecl)]
	public static extern char8** MIX_GetTrackTags(MIX_Track*track, int32*count);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_Init();
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Audio* MIX_LoadAudio(MIX_Mixer*mixer, char8*path, bool predecode);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Audio* MIX_LoadAudioNoCopy(MIX_Mixer*mixer, void*data, SDL_Size datalen, bool free_when_done);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Audio* MIX_LoadAudioWithProperties(SDL_PropertiesID props);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Audio* MIX_LoadAudio_IO(MIX_Mixer*mixer, SDL_IOStream*io, bool predecode, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Audio* MIX_LoadRawAudio(MIX_Mixer*mixer, void*data, SDL_Size datalen, SDL_AudioSpec*spec);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Audio* MIX_LoadRawAudioNoCopy(MIX_Mixer*mixer, void*data, SDL_Size datalen, SDL_AudioSpec*spec, bool free_when_done);
	[CLink, CallingConvention(.Cdecl)]
	public static extern MIX_Audio* MIX_LoadRawAudio_IO(MIX_Mixer*mixer, SDL_IOStream*io, SDL_AudioSpec*spec, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void MIX_LockMixer(MIX_Mixer*mixer);
	[CLink, CallingConvention(.Cdecl)]
	public static extern Sint64 MIX_MSToFrames(int32 sample_rate, Sint64 ms);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_PauseAllTracks(MIX_Mixer*mixer);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_PauseTag(MIX_Mixer*mixer, char8*tag);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_PauseTrack(MIX_Track*track);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_PlayAudio(MIX_Mixer*mixer, MIX_Audio*audio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_PlayTag(MIX_Mixer*mixer, char8*tag, SDL_PropertiesID options);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_PlayTrack(MIX_Track*track, SDL_PropertiesID options);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void MIX_Quit();
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_ResumeAllTracks(MIX_Mixer*mixer);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_ResumeTag(MIX_Mixer*mixer, char8*tag);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_ResumeTrack(MIX_Track*track);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetGroupPostMixCallback(MIX_Group*group, MIX_GroupMixCallback cb, void*userdata);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetMixerFrequencyRatio(MIX_Mixer*mixer, float ratio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetMixerGain(MIX_Mixer*mixer, float gain);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetPostMixCallback(MIX_Mixer*mixer, MIX_PostMixCallback cb, void*userdata);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTagGain(MIX_Mixer*mixer, char8*tag, float gain);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTrack3DPosition(MIX_Track*track, MIX_Point3D*position);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTrackAudio(MIX_Track*track, MIX_Audio*audio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTrackAudioStream(MIX_Track*track, SDL_AudioStream*stream);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTrackCookedCallback(MIX_Track*track, MIX_TrackMixCallback cb, void*userdata);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTrackFrequencyRatio(MIX_Track*track, float ratio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTrackGain(MIX_Track*track, float gain);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTrackGroup(MIX_Track*track, MIX_Group*group);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTrackIOStream(MIX_Track*track, SDL_IOStream*io, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTrackLoops(MIX_Track*track, int32 num_loops);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTrackOutputChannelMap(MIX_Track*track, int32*chmap, int32 count);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTrackPlaybackPosition(MIX_Track*track, Sint64 frames);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTrackRawCallback(MIX_Track*track, MIX_TrackMixCallback cb, void*userdata);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTrackRawIOStream(MIX_Track*track, SDL_IOStream*io, SDL_AudioSpec*spec, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTrackStereo(MIX_Track*track, MIX_StereoGains*gains);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_SetTrackStoppedCallback(MIX_Track*track, MIX_TrackStoppedCallback cb, void*userdata);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_StopAllTracks(MIX_Mixer*mixer, Sint64 fade_out_ms);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_StopTag(MIX_Mixer*mixer, char8*tag, Sint64 fade_out_ms);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_StopTrack(MIX_Track*track, Sint64 fade_out_frames);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_TagTrack(MIX_Track*track, char8*tag);
	[CLink, CallingConvention(.Cdecl)]
	public static extern Sint64 MIX_TrackFramesToMS(MIX_Track*track, Sint64 frames);
	[CLink, CallingConvention(.Cdecl)]
	public static extern Sint64 MIX_TrackMSToFrames(MIX_Track*track, Sint64 ms);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_TrackPaused(MIX_Track*track);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool MIX_TrackPlaying(MIX_Track*track);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void MIX_UnlockMixer(MIX_Mixer*mixer);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void MIX_UntagTrack(MIX_Track*track, char8*tag);
	[CLink, CallingConvention(.Cdecl)]
	public static extern int32 MIX_Version();
}
}
