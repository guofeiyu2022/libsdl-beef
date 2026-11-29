// Generated from SDL_image 3.4.8 C headers by tools/GenerateBindings.cpp.
// Do not edit by hand. Source: https://github.com/libsdl-org/SDL_image/tree/release-3.4.8
using System;

namespace SDL3
{

public struct IMG_AnimationDecoder;
public struct IMG_AnimationEncoder;

[AllowDuplicates]
public enum IMG_AnimationDecoderStatus : int32
{
	IMG_DECODER_STATUS_INVALID = -1,
	IMG_DECODER_STATUS_OK = 0,
	IMG_DECODER_STATUS_FAILED = 1,
	IMG_DECODER_STATUS_COMPLETE = 2,
}

[CRepr]
public struct IMG_Animation
{
	public int32 w;
	public int32 h;
	public int32 count;
	public SDL_Surface** frames;
	public int32* delays;
}

public static class IMG
{
	public const String IMG_PROP_ANIMATION_DECODER_CREATE_AVIF_ALLOW_INCREMENTAL_BOOLEAN = "SDL_image.animation_decoder.create.avif.allow_incremental";
	public const String IMG_PROP_ANIMATION_DECODER_CREATE_AVIF_ALLOW_PROGRESSIVE_BOOLEAN = "SDL_image.animation_decoder.create.avif.allow_progressive";
	public const String IMG_PROP_ANIMATION_DECODER_CREATE_AVIF_MAX_THREADS_NUMBER = "SDL_image.animation_decoder.create.avif.max_threads";
	public const String IMG_PROP_ANIMATION_DECODER_CREATE_FILENAME_STRING = "SDL_image.animation_decoder.create.filename";
	public const String IMG_PROP_ANIMATION_DECODER_CREATE_GIF_NUM_COLORS_NUMBER = "SDL_image.animation_encoder.create.gif.num_colors";
	public const String IMG_PROP_ANIMATION_DECODER_CREATE_GIF_TRANSPARENT_COLOR_INDEX_NUMBER = "SDL_image.animation_encoder.create.gif.transparent_color_index";
	public const String IMG_PROP_ANIMATION_DECODER_CREATE_IOSTREAM_AUTOCLOSE_BOOLEAN = "SDL_image.animation_decoder.create.iostream.autoclose";
	public const String IMG_PROP_ANIMATION_DECODER_CREATE_IOSTREAM_POINTER = "SDL_image.animation_decoder.create.iostream";
	public const String IMG_PROP_ANIMATION_DECODER_CREATE_TIMEBASE_DENOMINATOR_NUMBER = "SDL_image.animation_decoder.create.timebase.denominator";
	public const String IMG_PROP_ANIMATION_DECODER_CREATE_TIMEBASE_NUMERATOR_NUMBER = "SDL_image.animation_decoder.create.timebase.numerator";
	public const String IMG_PROP_ANIMATION_DECODER_CREATE_TYPE_STRING = "SDL_image.animation_decoder.create.type";
	public const String IMG_PROP_ANIMATION_ENCODER_CREATE_AVIF_KEYFRAME_INTERVAL_NUMBER = "SDL_image.animation_encoder.create.avif.keyframe_interval";
	public const String IMG_PROP_ANIMATION_ENCODER_CREATE_AVIF_MAX_THREADS_NUMBER = "SDL_image.animation_encoder.create.avif.max_threads";
	public const String IMG_PROP_ANIMATION_ENCODER_CREATE_FILENAME_STRING = "SDL_image.animation_encoder.create.filename";
	public const String IMG_PROP_ANIMATION_ENCODER_CREATE_GIF_USE_LUT_BOOLEAN = "SDL_image.animation_encoder.create.gif.use_lut";
	public const String IMG_PROP_ANIMATION_ENCODER_CREATE_IOSTREAM_AUTOCLOSE_BOOLEAN = "SDL_image.animation_encoder.create.iostream.autoclose";
	public const String IMG_PROP_ANIMATION_ENCODER_CREATE_IOSTREAM_POINTER = "SDL_image.animation_encoder.create.iostream";
	public const String IMG_PROP_ANIMATION_ENCODER_CREATE_QUALITY_NUMBER = "SDL_image.animation_encoder.create.quality";
	public const String IMG_PROP_ANIMATION_ENCODER_CREATE_TIMEBASE_DENOMINATOR_NUMBER = "SDL_image.animation_encoder.create.timebase.denominator";
	public const String IMG_PROP_ANIMATION_ENCODER_CREATE_TIMEBASE_NUMERATOR_NUMBER = "SDL_image.animation_encoder.create.timebase.numerator";
	public const String IMG_PROP_ANIMATION_ENCODER_CREATE_TYPE_STRING = "SDL_image.animation_encoder.create.type";
	public const String IMG_PROP_METADATA_AUTHOR_STRING = "SDL_image.metadata.author";
	public const String IMG_PROP_METADATA_COPYRIGHT_STRING = "SDL_image.metadata.copyright";
	public const String IMG_PROP_METADATA_CREATION_TIME_STRING = "SDL_image.metadata.creation_time";
	public const String IMG_PROP_METADATA_DESCRIPTION_STRING = "SDL_image.metadata.description";
	public const String IMG_PROP_METADATA_FRAME_COUNT_NUMBER = "SDL_image.metadata.frame_count";
	public const String IMG_PROP_METADATA_IGNORE_PROPS_BOOLEAN = "SDL_image.metadata.ignore_props";
	public const String IMG_PROP_METADATA_LOOP_COUNT_NUMBER = "SDL_image.metadata.loop_count";
	public const String IMG_PROP_METADATA_TITLE_STRING = "SDL_image.metadata.title";
	public const int32 SDL_IMAGE_MAJOR_VERSION = 3;
	public const int32 SDL_IMAGE_MICRO_VERSION = 8;
	public const int32 SDL_IMAGE_MINOR_VERSION = 4;
	public const int32 SDL_IMAGE_VERSION = 3004008;

	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_AddAnimationEncoderFrame(IMG_AnimationEncoder*encoder, SDL_Surface*surface, Uint64 duration);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_CloseAnimationDecoder(IMG_AnimationDecoder*decoder);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_CloseAnimationEncoder(IMG_AnimationEncoder*encoder);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Cursor* IMG_CreateAnimatedCursor(IMG_Animation*anim, int32 hot_x, int32 hot_y);
	[CLink, CallingConvention(.Cdecl)]
	public static extern IMG_AnimationDecoder* IMG_CreateAnimationDecoder(char8*file);
	[CLink, CallingConvention(.Cdecl)]
	public static extern IMG_AnimationDecoder* IMG_CreateAnimationDecoderWithProperties(SDL_PropertiesID props);
	[CLink, CallingConvention(.Cdecl)]
	public static extern IMG_AnimationDecoder* IMG_CreateAnimationDecoder_IO(SDL_IOStream*src, bool closeio, char8*type);
	[CLink, CallingConvention(.Cdecl)]
	public static extern IMG_AnimationEncoder* IMG_CreateAnimationEncoder(char8*file);
	[CLink, CallingConvention(.Cdecl)]
	public static extern IMG_AnimationEncoder* IMG_CreateAnimationEncoderWithProperties(SDL_PropertiesID props);
	[CLink, CallingConvention(.Cdecl)]
	public static extern IMG_AnimationEncoder* IMG_CreateAnimationEncoder_IO(SDL_IOStream*dst, bool closeio, char8*type);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void IMG_FreeAnimation(IMG_Animation*anim);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_GetAnimationDecoderFrame(IMG_AnimationDecoder*decoder, SDL_Surface**frame, Uint64*duration);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_PropertiesID IMG_GetAnimationDecoderProperties(IMG_AnimationDecoder*decoder);
	[CLink, CallingConvention(.Cdecl)]
	public static extern IMG_AnimationDecoderStatus IMG_GetAnimationDecoderStatus(IMG_AnimationDecoder*decoder);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_GetClipboardImage();
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_Load(char8*file);
	[CLink, CallingConvention(.Cdecl)]
	public static extern IMG_Animation* IMG_LoadANIAnimation_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern IMG_Animation* IMG_LoadAPNGAnimation_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern IMG_Animation* IMG_LoadAVIFAnimation_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadAVIF_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern IMG_Animation* IMG_LoadAnimation(char8*file);
	[CLink, CallingConvention(.Cdecl)]
	public static extern IMG_Animation* IMG_LoadAnimationTyped_IO(SDL_IOStream*src, bool closeio, char8*type);
	[CLink, CallingConvention(.Cdecl)]
	public static extern IMG_Animation* IMG_LoadAnimation_IO(SDL_IOStream*src, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadBMP_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadCUR_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern IMG_Animation* IMG_LoadGIFAnimation_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadGIF_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_GPUTexture* IMG_LoadGPUTexture(SDL_GPUDevice*device, SDL_GPUCopyPass*copy_pass, char8*file, int32*width, int32*height);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_GPUTexture* IMG_LoadGPUTextureTyped_IO(SDL_GPUDevice*device, SDL_GPUCopyPass*copy_pass, SDL_IOStream*src, bool closeio, char8*type, int32*width, int32*height);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_GPUTexture* IMG_LoadGPUTexture_IO(SDL_GPUDevice*device, SDL_GPUCopyPass*copy_pass, SDL_IOStream*src, bool closeio, int32*width, int32*height);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadICO_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadJPG_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadJXL_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadLBM_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadPCX_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadPNG_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadPNM_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadQOI_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadSVG_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadSizedSVG_IO(SDL_IOStream*src, int32 width, int32 height);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadTGA_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadTIF_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Texture* IMG_LoadTexture(SDL_Renderer*renderer, char8*file);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Texture* IMG_LoadTextureTyped_IO(SDL_Renderer*renderer, SDL_IOStream*src, bool closeio, char8*type);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Texture* IMG_LoadTexture_IO(SDL_Renderer*renderer, SDL_IOStream*src, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadTyped_IO(SDL_IOStream*src, bool closeio, char8*type);
	[CLink, CallingConvention(.Cdecl)]
	public static extern IMG_Animation* IMG_LoadWEBPAnimation_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadWEBP_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadXCF_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadXPM_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_LoadXV_IO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_Load_IO(SDL_IOStream*src, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_ReadXPMFromArray(char8**xpm);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* IMG_ReadXPMFromArrayToRGB888(char8**xpm);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_ResetAnimationDecoder(IMG_AnimationDecoder*decoder);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_Save(SDL_Surface*surface, char8*file);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveANIAnimation_IO(IMG_Animation*anim, SDL_IOStream*dst, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveAPNGAnimation_IO(IMG_Animation*anim, SDL_IOStream*dst, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveAVIF(SDL_Surface*surface, char8*file, int32 quality);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveAVIFAnimation_IO(IMG_Animation*anim, SDL_IOStream*dst, bool closeio, int32 quality);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveAVIF_IO(SDL_Surface*surface, SDL_IOStream*dst, bool closeio, int32 quality);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveAnimation(IMG_Animation*anim, char8*file);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveAnimationTyped_IO(IMG_Animation*anim, SDL_IOStream*dst, bool closeio, char8*type);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveBMP(SDL_Surface*surface, char8*file);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveBMP_IO(SDL_Surface*surface, SDL_IOStream*dst, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveCUR(SDL_Surface*surface, char8*file);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveCUR_IO(SDL_Surface*surface, SDL_IOStream*dst, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveGIF(SDL_Surface*surface, char8*file);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveGIFAnimation_IO(IMG_Animation*anim, SDL_IOStream*dst, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveGIF_IO(SDL_Surface*surface, SDL_IOStream*dst, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveICO(SDL_Surface*surface, char8*file);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveICO_IO(SDL_Surface*surface, SDL_IOStream*dst, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveJPG(SDL_Surface*surface, char8*file, int32 quality);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveJPG_IO(SDL_Surface*surface, SDL_IOStream*dst, bool closeio, int32 quality);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SavePNG(SDL_Surface*surface, char8*file);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SavePNG_IO(SDL_Surface*surface, SDL_IOStream*dst, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveTGA(SDL_Surface*surface, char8*file);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveTGA_IO(SDL_Surface*surface, SDL_IOStream*dst, bool closeio);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveTyped_IO(SDL_Surface*surface, SDL_IOStream*dst, bool closeio, char8*type);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveWEBP(SDL_Surface*surface, char8*file, float quality);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveWEBPAnimation_IO(IMG_Animation*anim, SDL_IOStream*dst, bool closeio, int32 quality);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_SaveWEBP_IO(SDL_Surface*surface, SDL_IOStream*dst, bool closeio, float quality);
	[CLink, CallingConvention(.Cdecl)]
	public static extern int32 IMG_Version();
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isANI(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isAVIF(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isBMP(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isCUR(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isGIF(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isICO(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isJPG(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isJXL(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isLBM(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isPCX(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isPNG(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isPNM(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isQOI(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isSVG(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isTIF(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isWEBP(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isXCF(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isXPM(SDL_IOStream*src);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool IMG_isXV(SDL_IOStream*src);
}
}
