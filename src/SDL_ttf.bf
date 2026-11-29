// Generated from SDL_ttf 3.2.2 C headers by tools/GenerateBindings.cpp.
// Do not edit by hand. Source: https://github.com/libsdl-org/SDL_ttf/tree/release-3.2.2
using System;

namespace SDL3
{
public typealias TTF_FontStyleFlags = Uint32;
public typealias TTF_SubStringFlags = Uint32;

public struct TTF_Font;
public struct TTF_TextLayout;

[AllowDuplicates]
public enum TTF_Direction : int32
{
	TTF_DIRECTION_INVALID = 0,
	TTF_DIRECTION_LTR = 4,
	TTF_DIRECTION_RTL = 5,
	TTF_DIRECTION_TTB = 6,
	TTF_DIRECTION_BTT = 7,
}

[AllowDuplicates]
public enum TTF_DrawCommand : int32
{
	TTF_DRAW_COMMAND_NOOP = 0,
	TTF_DRAW_COMMAND_FILL = 1,
	TTF_DRAW_COMMAND_COPY = 2,
}

[AllowDuplicates]
public enum TTF_GPUTextEngineWinding : int32
{
	TTF_GPU_TEXTENGINE_WINDING_INVALID = -1,
	TTF_GPU_TEXTENGINE_WINDING_CLOCKWISE = 0,
	TTF_GPU_TEXTENGINE_WINDING_COUNTER_CLOCKWISE = 1,
}

[AllowDuplicates]
public enum TTF_HintingFlags : int32
{
	TTF_HINTING_INVALID = -1,
	TTF_HINTING_NORMAL = 0,
	TTF_HINTING_LIGHT = 1,
	TTF_HINTING_MONO = 2,
	TTF_HINTING_NONE = 3,
	TTF_HINTING_LIGHT_SUBPIXEL = 4,
}

[AllowDuplicates]
public enum TTF_HorizontalAlignment : int32
{
	TTF_HORIZONTAL_ALIGN_INVALID = -1,
	TTF_HORIZONTAL_ALIGN_LEFT = 0,
	TTF_HORIZONTAL_ALIGN_CENTER = 1,
	TTF_HORIZONTAL_ALIGN_RIGHT = 2,
}

[AllowDuplicates]
public enum TTF_ImageType : int32
{
	TTF_IMAGE_INVALID = 0,
	TTF_IMAGE_ALPHA = 1,
	TTF_IMAGE_COLOR = 2,
	TTF_IMAGE_SDF = 3,
}

[CRepr]
public struct TTF_CopyOperation
{
	public TTF_DrawCommand cmd;
	public int32 text_offset;
	public TTF_Font* glyph_font;
	public Uint32 glyph_index;
	public SDL_Rect src;
	public SDL_Rect dst;
	public void* reserved;
}

[CRepr, Union]
public struct TTF_DrawOperation
{
	public TTF_DrawCommand cmd;
	public TTF_FillOperation fill;
	public TTF_CopyOperation copy;
}

[CRepr]
public struct TTF_FillOperation
{
	public TTF_DrawCommand cmd;
	public SDL_Rect rect;
}

[CRepr]
public struct TTF_GPUAtlasDrawSequence
{
	public SDL_GPUTexture* atlas_texture;
	public SDL_FPoint* xy;
	public SDL_FPoint* uv;
	public int32 num_vertices;
	public int32* indices;
	public int32 num_indices;
	public TTF_ImageType image_type;
	public TTF_GPUAtlasDrawSequence* next;
}

[CRepr]
public struct TTF_SubString
{
	public TTF_SubStringFlags flags;
	public int32 offset;
	public int32 length;
	public int32 line_index;
	public int32 cluster_index;
	public SDL_Rect rect;
}

[CRepr]
public struct TTF_Text
{
	public char8* text;
	public int32 num_lines;
	public int32 refcount;
	public TTF_TextData* internal_;
}

[CRepr]
public struct TTF_TextData
{
	public TTF_Font* font;
	public SDL_FColor color;
	public bool needs_layout_update;
	public TTF_TextLayout* layout;
	public int32 x;
	public int32 y;
	public int32 w;
	public int32 h;
	public int32 num_ops;
	public TTF_DrawOperation* ops;
	public int32 num_clusters;
	public TTF_SubString* clusters;
	public SDL_PropertiesID props;
	public bool needs_engine_update;
	public TTF_TextEngine* engine;
	public void* engine_text;
}

[CRepr]
public struct TTF_TextEngine
{
	public Uint32 version;
	public void* userdata;
	public function [CallingConvention(.Cdecl)] bool(void*arg0, TTF_Text*arg1) CreateText;
	public function [CallingConvention(.Cdecl)] void(void*arg0, TTF_Text*arg1) DestroyText;
}

public static class TTF
{
	public const int32 SDL_TTF_MAJOR_VERSION = 3;
	public const int32 SDL_TTF_MICRO_VERSION = 2;
	public const int32 SDL_TTF_MINOR_VERSION = 2;
	public const int32 SDL_TTF_VERSION = 3002002;
	public const int32 TTF_FONT_WEIGHT_BLACK = 900;
	public const int32 TTF_FONT_WEIGHT_BOLD = 700;
	public const int32 TTF_FONT_WEIGHT_EXTRA_BLACK = 950;
	public const int32 TTF_FONT_WEIGHT_EXTRA_BOLD = 800;
	public const int32 TTF_FONT_WEIGHT_EXTRA_LIGHT = 200;
	public const int32 TTF_FONT_WEIGHT_LIGHT = 300;
	public const int32 TTF_FONT_WEIGHT_MEDIUM = 500;
	public const int32 TTF_FONT_WEIGHT_NORMAL = 400;
	public const int32 TTF_FONT_WEIGHT_SEMI_BOLD = 600;
	public const int32 TTF_FONT_WEIGHT_THIN = 100;
	public const String TTF_PROP_FONT_CREATE_EXISTING_FONT = "SDL_ttf.font.create.existing_font";
	public const String TTF_PROP_FONT_CREATE_FACE_NUMBER = "SDL_ttf.font.create.face";
	public const String TTF_PROP_FONT_CREATE_FILENAME_STRING = "SDL_ttf.font.create.filename";
	public const String TTF_PROP_FONT_CREATE_HORIZONTAL_DPI_NUMBER = "SDL_ttf.font.create.hdpi";
	public const String TTF_PROP_FONT_CREATE_IOSTREAM_AUTOCLOSE_BOOLEAN = "SDL_ttf.font.create.iostream.autoclose";
	public const String TTF_PROP_FONT_CREATE_IOSTREAM_OFFSET_NUMBER = "SDL_ttf.font.create.iostream.offset";
	public const String TTF_PROP_FONT_CREATE_IOSTREAM_POINTER = "SDL_ttf.font.create.iostream";
	public const String TTF_PROP_FONT_CREATE_SIZE_FLOAT = "SDL_ttf.font.create.size";
	public const String TTF_PROP_FONT_CREATE_VERTICAL_DPI_NUMBER = "SDL_ttf.font.create.vdpi";
	public const String TTF_PROP_FONT_OUTLINE_LINE_CAP_NUMBER = "SDL_ttf.font.outline.line_cap";
	public const String TTF_PROP_FONT_OUTLINE_LINE_JOIN_NUMBER = "SDL_ttf.font.outline.line_join";
	public const String TTF_PROP_FONT_OUTLINE_MITER_LIMIT_NUMBER = "SDL_ttf.font.outline.miter_limit";
	public const String TTF_PROP_GPU_TEXT_ENGINE_ATLAS_TEXTURE_SIZE = "SDL_ttf.gpu_text_engine.create.atlas_texture_size";
	public const String TTF_PROP_GPU_TEXT_ENGINE_DEVICE = "SDL_ttf.gpu_text_engine.create.device";
	public const String TTF_PROP_RENDERER_TEXT_ENGINE_ATLAS_TEXTURE_SIZE = "SDL_ttf.renderer_text_engine.create.atlas_texture_size";
	public const String TTF_PROP_RENDERER_TEXT_ENGINE_RENDERER = "SDL_ttf.renderer_text_engine.create.renderer";
	public const int32 TTF_STYLE_BOLD = 1;
	public const int32 TTF_STYLE_ITALIC = 2;
	public const int32 TTF_STYLE_NORMAL = 0;
	public const int32 TTF_STYLE_STRIKETHROUGH = 8;
	public const int32 TTF_STYLE_UNDERLINE = 4;
	public const int32 TTF_SUBSTRING_DIRECTION_MASK = 255;
	public const int32 TTF_SUBSTRING_LINE_END = 1024;
	public const int32 TTF_SUBSTRING_LINE_START = 512;
	public const int32 TTF_SUBSTRING_TEXT_END = 2048;
	public const int32 TTF_SUBSTRING_TEXT_START = 256;

	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_AddFallbackFont(TTF_Font*font, TTF_Font*fallback);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_AppendTextString(TTF_Text*text, char8*string_, SDL_Size length);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_ClearFallbackFonts(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_CloseFont(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_Font* TTF_CopyFont(TTF_Font*existing_font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_TextEngine* TTF_CreateGPUTextEngine(SDL_GPUDevice*device);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_TextEngine* TTF_CreateGPUTextEngineWithProperties(SDL_PropertiesID props);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_TextEngine* TTF_CreateRendererTextEngine(SDL_Renderer*renderer);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_TextEngine* TTF_CreateRendererTextEngineWithProperties(SDL_PropertiesID props);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_TextEngine* TTF_CreateSurfaceTextEngine();
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_Text* TTF_CreateText(TTF_TextEngine*engine, TTF_Font*font, char8*text, SDL_Size length);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_DeleteTextString(TTF_Text*text, int32 offset, int32 length);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_DestroyGPUTextEngine(TTF_TextEngine*engine);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_DestroyRendererTextEngine(TTF_TextEngine*engine);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_DestroySurfaceTextEngine(TTF_TextEngine*engine);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_DestroyText(TTF_Text*text);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_DrawRendererText(TTF_Text*text, float x, float y);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_DrawSurfaceText(TTF_Text*text, int32 x, int32 y, SDL_Surface*surface);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_FontHasGlyph(TTF_Font*font, Uint32 ch);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_FontIsFixedWidth(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_FontIsScalable(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern int32 TTF_GetFontAscent(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetFontDPI(TTF_Font*font, int32*hdpi, int32*vdpi);
	[CLink, CallingConvention(.Cdecl)]
	public static extern int32 TTF_GetFontDescent(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_Direction TTF_GetFontDirection(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern char8* TTF_GetFontFamilyName(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern Uint32 TTF_GetFontGeneration(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern int32 TTF_GetFontHeight(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_HintingFlags TTF_GetFontHinting(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetFontKerning(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern int32 TTF_GetFontLineSkip(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern int32 TTF_GetFontOutline(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_PropertiesID TTF_GetFontProperties(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetFontSDF(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern Uint32 TTF_GetFontScript(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern float TTF_GetFontSize(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_FontStyleFlags TTF_GetFontStyle(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern char8* TTF_GetFontStyleName(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern int32 TTF_GetFontWeight(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_HorizontalAlignment TTF_GetFontWrapAlignment(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_GetFreeTypeVersion(int32*major, int32*minor, int32*patch);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_GPUAtlasDrawSequence* TTF_GetGPUTextDrawData(TTF_Text*text);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_GPUTextEngineWinding TTF_GetGPUTextEngineWinding(TTF_TextEngine*engine);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* TTF_GetGlyphImage(TTF_Font*font, Uint32 ch, TTF_ImageType*image_type);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* TTF_GetGlyphImageForIndex(TTF_Font*font, Uint32 glyph_index, TTF_ImageType*image_type);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetGlyphKerning(TTF_Font*font, Uint32 previous_ch, Uint32 ch, int32*kerning);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetGlyphMetrics(TTF_Font*font, Uint32 ch, int32*minx, int32*maxx, int32*miny, int32*maxy, int32*advance);
	[CLink, CallingConvention(.Cdecl)]
	public static extern Uint32 TTF_GetGlyphScript(Uint32 ch);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_GetHarfBuzzVersion(int32*major, int32*minor, int32*patch);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetNextTextSubString(TTF_Text*text, TTF_SubString*substring, TTF_SubString*next);
	[CLink, CallingConvention(.Cdecl)]
	public static extern int32 TTF_GetNumFontFaces(TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetPreviousTextSubString(TTF_Text*text, TTF_SubString*substring, TTF_SubString*previous);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetStringSize(TTF_Font*font, char8*text, SDL_Size length, int32*w, int32*h);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetStringSizeWrapped(TTF_Font*font, char8*text, SDL_Size length, int32 wrap_width, int32*w, int32*h);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetTextColor(TTF_Text*text, Uint8*r, Uint8*g, Uint8*b, Uint8*a);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetTextColorFloat(TTF_Text*text, float*r, float*g, float*b, float*a);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_Direction TTF_GetTextDirection(TTF_Text*text);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_TextEngine* TTF_GetTextEngine(TTF_Text*text);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_Font* TTF_GetTextFont(TTF_Text*text);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetTextPosition(TTF_Text*text, int32*x, int32*y);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_PropertiesID TTF_GetTextProperties(TTF_Text*text);
	[CLink, CallingConvention(.Cdecl)]
	public static extern Uint32 TTF_GetTextScript(TTF_Text*text);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetTextSize(TTF_Text*text, int32*w, int32*h);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetTextSubString(TTF_Text*text, int32 offset, TTF_SubString*substring);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetTextSubStringForLine(TTF_Text*text, int32 line, TTF_SubString*substring);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetTextSubStringForPoint(TTF_Text*text, int32 x, int32 y, TTF_SubString*substring);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_SubString** TTF_GetTextSubStringsForRange(TTF_Text*text, int32 offset, int32 length, int32*count);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_GetTextWrapWidth(TTF_Text*text, int32*wrap_width);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_Init();
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_InsertTextString(TTF_Text*text, int32 offset, char8*string_, SDL_Size length);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_MeasureString(TTF_Font*font, char8*text, SDL_Size length, int32 max_width, int32*measured_width, SDL_Size*measured_length);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_Font* TTF_OpenFont(char8*file, float ptsize);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_Font* TTF_OpenFontIO(SDL_IOStream*src, bool closeio, float ptsize);
	[CLink, CallingConvention(.Cdecl)]
	public static extern TTF_Font* TTF_OpenFontWithProperties(SDL_PropertiesID props);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_Quit();
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_RemoveFallbackFont(TTF_Font*font, TTF_Font*fallback);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* TTF_RenderGlyph_Blended(TTF_Font*font, Uint32 ch, SDL_Color fg);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* TTF_RenderGlyph_LCD(TTF_Font*font, Uint32 ch, SDL_Color fg, SDL_Color bg);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* TTF_RenderGlyph_Shaded(TTF_Font*font, Uint32 ch, SDL_Color fg, SDL_Color bg);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* TTF_RenderGlyph_Solid(TTF_Font*font, Uint32 ch, SDL_Color fg);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* TTF_RenderText_Blended(TTF_Font*font, char8*text, SDL_Size length, SDL_Color fg);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* TTF_RenderText_Blended_Wrapped(TTF_Font*font, char8*text, SDL_Size length, SDL_Color fg, int32 wrap_width);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* TTF_RenderText_LCD(TTF_Font*font, char8*text, SDL_Size length, SDL_Color fg, SDL_Color bg);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* TTF_RenderText_LCD_Wrapped(TTF_Font*font, char8*text, SDL_Size length, SDL_Color fg, SDL_Color bg, int32 wrap_width);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* TTF_RenderText_Shaded(TTF_Font*font, char8*text, SDL_Size length, SDL_Color fg, SDL_Color bg);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* TTF_RenderText_Shaded_Wrapped(TTF_Font*font, char8*text, SDL_Size length, SDL_Color fg, SDL_Color bg, int32 wrap_width);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* TTF_RenderText_Solid(TTF_Font*font, char8*text, SDL_Size length, SDL_Color fg);
	[CLink, CallingConvention(.Cdecl)]
	public static extern SDL_Surface* TTF_RenderText_Solid_Wrapped(TTF_Font*font, char8*text, SDL_Size length, SDL_Color fg, int32 wrapLength);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetFontDirection(TTF_Font*font, TTF_Direction direction);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_SetFontHinting(TTF_Font*font, TTF_HintingFlags hinting);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_SetFontKerning(TTF_Font*font, bool enabled);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetFontLanguage(TTF_Font*font, char8*language_bcp47);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_SetFontLineSkip(TTF_Font*font, int32 lineskip);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetFontOutline(TTF_Font*font, int32 outline);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetFontSDF(TTF_Font*font, bool enabled);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetFontScript(TTF_Font*font, Uint32 script);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetFontSize(TTF_Font*font, float ptsize);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetFontSizeDPI(TTF_Font*font, float ptsize, int32 hdpi, int32 vdpi);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_SetFontStyle(TTF_Font*font, TTF_FontStyleFlags style);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_SetFontWrapAlignment(TTF_Font*font, TTF_HorizontalAlignment align);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_SetGPUTextEngineWinding(TTF_TextEngine*engine, TTF_GPUTextEngineWinding winding);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetTextColor(TTF_Text*text, Uint8 r, Uint8 g, Uint8 b, Uint8 a);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetTextColorFloat(TTF_Text*text, float r, float g, float b, float a);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetTextDirection(TTF_Text*text, TTF_Direction direction);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetTextEngine(TTF_Text*text, TTF_TextEngine*engine);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetTextFont(TTF_Text*text, TTF_Font*font);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetTextPosition(TTF_Text*text, int32 x, int32 y);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetTextScript(TTF_Text*text, Uint32 script);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetTextString(TTF_Text*text, char8*string_, SDL_Size length);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetTextWrapWhitespaceVisible(TTF_Text*text, bool visible);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_SetTextWrapWidth(TTF_Text*text, int32 wrap_width);
	[CLink, CallingConvention(.Cdecl)]
	public static extern Uint32 TTF_StringToTag(char8*string_);
	[CLink, CallingConvention(.Cdecl)]
	public static extern void TTF_TagToString(Uint32 tag, char8*string_, SDL_Size size);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_TextWrapWhitespaceVisible(TTF_Text*text);
	[CLink, CallingConvention(.Cdecl)]
	public static extern bool TTF_UpdateText(TTF_Text*text);
	[CLink, CallingConvention(.Cdecl)]
	public static extern int32 TTF_Version();
	[CLink, CallingConvention(.Cdecl)]
	public static extern int32 TTF_WasInit();
}
}
