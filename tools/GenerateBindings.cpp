// Independently generates Beef bindings from the Clang C AST of SDL3 3.4.20,
// SDL_ttf 3.2.2, SDL_mixer 3.2.4, and SDL_image 3.4.8.
// Uses only the C runtime so the native tool can be compiled directly with the Android NDK clang++.
#include <ctype.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
class String
{
public:
    String() : mData(new char[1]), mLength(0), mCapacity(1) { mData[0] = 0; }
    String(const char *text) : mData(NULL), mLength(0), mCapacity(0) { Assign(text); }
    String(const String &other) : mData(NULL), mLength(0), mCapacity(0) { Assign(other.mData); }
    ~String() { delete[] mData; }
    String &operator=(const String &other) {
        if (this != &other) Assign(other.mData);
        return *this;
    }
    String &operator=(const char *text) { Assign(text); return *this; }
    String &operator+=(const String &other) { Append(other.mData); return *this; }
    String &operator+=(const char *text) { Append(text); return *this; }
    String &operator+=(char ch) { Append(ch); return *this; }
    char &operator[](size_t index) { return mData[index]; }
    char operator[](size_t index) const { return mData[index]; }
    const char *c_str() const { return mData; }
    size_t Length() const { return mLength; }
    bool Empty() const { return mLength == 0; }
    bool StartsWith(const char *text) const { return strncmp(mData, text, strlen(text)) == 0; }
    bool EndsWith(const char *text) const {
        size_t length = strlen(text);
        return mLength >= length && strcmp(mData + mLength - length, text) == 0;
    }
    bool Contains(const char *text) const { return Find(text) >= 0; }
    int Find(char ch, size_t start = 0) const {
        for (size_t i = start; i < mLength; i++) if (mData[i] == ch) return (int)i;
        return -1;
    }
    int Find(const char *text, size_t start = 0) const {
        size_t length = strlen(text);
        if (length == 0 || start > mLength || length > mLength - start) return -1;
        for (size_t i = start; i <= mLength - length; i++)
            if (strncmp(mData + i, text, length) == 0) return (int)i;
        return -1;
    }
    int RFind(char ch) const {
        for (size_t i = mLength; i > 0; i--) if (mData[i - 1] == ch) return (int)i - 1;
        return -1;
    }
    String Substring(size_t start, size_t length = (size_t)-1) const {
        if (start > mLength) start = mLength;
        if (length == (size_t)-1 || length > mLength - start) length = mLength - start;
        String result;
        result.Assign(mData + start, length);
        return result;
    }
    String Trim() const {
        size_t start = 0, end = mLength;
        while (start < end && isspace((unsigned char)mData[start])) start++;
        while (end > start && isspace((unsigned char)mData[end - 1])) end--;
        return Substring(start, end - start);
    }
    String CollapseSpaces() const {
        String result;
        bool space = false;
        for (size_t i = 0; i < mLength; i++) {
            if (isspace((unsigned char)mData[i])) { space = true; continue; }
            if (space && !result.Empty()) result.Append(" ");
            result.Append(mData[i]);
            space = false;
        }
        return result;
    }
    String Replaced(const char *from, const char *to) const {
        String result;
        size_t fromLength = strlen(from), start = 0;
        if (fromLength == 0) return *this;
        while (start < mLength) {
            int found = Find(from, start);
            if (found < 0) { result.Append(mData + start); break; }
            result.Append(mData + start, (size_t)found - start);
            result.Append(to);
            start = (size_t)found + fromLength;
        }
        return result;
    }
    static String Format(const char *format, ...) {
        char buffer[4096];
        va_list args;
        va_start(args, format);
        vsnprintf(buffer, sizeof(buffer), format, args);
        va_end(args);
        return String(buffer);
    }
    void AssignBytes(const char *text, size_t length) { Assign(text, length); }
    void Append(const char *text) { Append(text, strlen(text)); }
    void Append(const char *text, size_t length) {
        Ensure(mLength + length + 1);
        if (length) memcpy(mData + mLength, text, length);
        mLength += length;
        mData[mLength] = 0;
    }
    void Append(char ch) {
        Ensure(mLength + 2);
        mData[mLength++] = ch;
        mData[mLength] = 0;
    }
private:
    char *mData;
    size_t mLength, mCapacity;
    void Assign(const char *text, size_t length = (size_t)-1) {
        if (length == (size_t)-1) length = strlen(text);
        Ensure(length + 1);
        if (length) memcpy(mData, text, length);
        mData[length] = 0;
        mLength = length;
    }
    void Ensure(size_t capacity) {
        if (capacity <= mCapacity) return;
        size_t newCapacity = mCapacity ? mCapacity : 16;
        while (newCapacity < capacity) newCapacity *= 2;
        char *newData = new char[newCapacity];
        if (mData) { memcpy(newData, mData, mLength + 1); delete[] mData; }
        mData = newData;
        mCapacity = newCapacity;
    }
};
static bool operator==(const String &left, const char *right) { return strcmp(left.c_str(), right) == 0; }
static bool operator==(const String &left, const String &right) { return strcmp(left.c_str(), right.c_str()) == 0; }
static bool operator!=(const String &left, const String &right) { return !(left == right); }
static bool operator<(const String &left, const String &right) { return strcmp(left.c_str(), right.c_str()) < 0; }
static String operator+(const String &left, const char *right) { String result(left); result += right; return result; }
static String operator+(const String &left, const String &right) { String result(left); result += right; return result; }
static String operator+(const char *left, const String &right) { String result(left); result += right; return result; }
template <typename T>
class Vector
{
public:
    Vector() : mData(NULL), mCount(0), mCapacity(0) {}
    ~Vector() { delete[] mData; }
    Vector(const Vector &other) : mData(NULL), mCount(0), mCapacity(0) {
        for (size_t i = 0; i < other.mCount; i++) Add(other.mData[i]);
    }
    Vector &operator=(const Vector &other) {
        if (this == &other) return *this;
        Clear();
        for (size_t i = 0; i < other.mCount; i++) Add(other.mData[i]);
        return *this;
    }
    size_t Count() const { return mCount; }
    bool Empty() const { return mCount == 0; }
    T &operator[](size_t index) { return mData[index]; }
    const T &operator[](size_t index) const { return mData[index]; }
    T &Add(const T &value) {
        Ensure(mCount + 1);
        mData[mCount] = value;
        return mData[mCount++];
    }
    T *Data() { return mData; }
    bool Contains(const T &value) const {
        for (size_t i = 0; i < mCount; i++) if (mData[i] == value) return true;
        return false;
    }
    void Clear() { mCount = 0; }
    void Sort() {
        for (size_t i = 1; i < mCount; i++) {
            T value = mData[i];
            size_t j = i;
            while (j > 0 && value < mData[j - 1]) { mData[j] = mData[j - 1]; j--; }
            mData[j] = value;
        }
    }
private:
    T *mData;
    size_t mCount, mCapacity;
    void Ensure(size_t capacity) {
        if (capacity <= mCapacity) return;
        size_t newCapacity = mCapacity ? mCapacity : 8;
        while (newCapacity < capacity) newCapacity *= 2;
        T *newData = new T[newCapacity];
        for (size_t i = 0; i < mCount; i++) newData[i] = mData[i];
        delete[] mData;
        mData = newData;
        mCapacity = newCapacity;
    }
};
template <typename T>
class Dictionary
{
public:
    T *Get(const String &key) {
        for (size_t i = 0; i < mKeys.Count(); i++) if (mKeys[i] == key) return &mValues[i];
        return NULL;
    }
    const T *Get(const String &key) const {
        for (size_t i = 0; i < mKeys.Count(); i++) if (mKeys[i] == key) return &mValues[i];
        return NULL;
    }
    T &Set(const String &key, const T &value) {
        for (size_t i = 0; i < mKeys.Count(); i++)
            if (mKeys[i] == key) { mValues[i] = value; return mValues[i]; }
        mKeys.Add(key);
        return mValues.Add(value);
    }
    bool Contains(const String &key) const { return Get(key) != NULL; }
    size_t Count() const { return mKeys.Count(); }
    const Vector<String> &Keys() const { return mKeys; }
    const Vector<T> &Values() const { return mValues; }
private:
    Vector<String> mKeys;
    Vector<T> mValues;
};
static void AddUnique(Vector<String> &items, const String &value) {
    for (size_t i = 0; i < items.Count(); i++) if (items[i] == value) return;
    items.Add(value);
}
static String Join(const Vector<String> &items, const char *separator) {
    String result;
    for (size_t i = 0; i < items.Count(); i++) {
        if (i) result += separator;
        result += items[i];
    }
    return result;
}
static String PathJoin(const String &root, const char *suffix) {
    String result = root;
    if (!result.Empty() && result[result.Length() - 1] != '\\' && result[result.Length() - 1] != '/') result += '\\';
    result += suffix;
    return result;
}
static String ReadFile(const String &path) {
    FILE *file = fopen(path.c_str(), "rb");
    if (!file) {
        fprintf(stderr, "Unable to read %s\n", path.c_str());
        exit(1);
    }
    fseek(file, 0, SEEK_END);
    long length = ftell(file);
    rewind(file);
    char *buffer = new char[length + 1];
    if (fread(buffer, 1, length, file) != (size_t)length) {
        fprintf(stderr, "Failed to read: %s\n", path.c_str());
        exit(1);
    }
    buffer[length] = 0;
    fclose(file);
    String result;
    result.AssignBytes(buffer, length);
    delete[] buffer;
    return result;
}
static void WriteFile(const String &path, const String &text) {
    FILE *file = fopen(path.c_str(), "wb");
    if (!file) {
        fprintf(stderr, "Unable to write %s\n", path.c_str());
        exit(1);
    }
    fwrite(text.c_str(), 1, text.Length(), file);
    fclose(file);
}
struct EnumEntry
{
    String Name;
    String Expression;
    uint64_t Value;
    bool Explicit;
    EnumEntry() : Value(0), Explicit(false) {}
    bool operator<(const EnumEntry &other) const { return Name < other.Name; }
};
struct EnumDecl
{
    String Name;
    Vector<EnumEntry> Entries;
    bool Unsigned;
    EnumDecl() : Unsigned(false) {}
    bool operator<(const EnumDecl &other) const { return Name < other.Name; }
};
struct RecordDecl
{
    String Name;
    bool IsUnion;
    Vector<String> Fields;
    RecordDecl() : IsUnion(false) {}
    bool operator<(const RecordDecl &other) const { return Name < other.Name; }
};
struct FunctionDecl
{
    String Name;
    String ReturnType;
    Vector<String> Parameters;
    bool operator<(const FunctionDecl &other) const { return Name < other.Name; }
};
static Vector<String> RecordTags, DefinedRecords, EnumValues, Skipped, EmittedConstants;
static Dictionary<String> Aliases, RawMacros;
static Dictionary<uint64_t> Values;
static Vector<EnumDecl> Enums;
static Vector<RecordDecl> Records;
static Vector<FunctionDecl> Functions;
enum BindingLibrary { BINDING_SDL3, BINDING_SDL_TTF, BINDING_SDL_MIXER, BINDING_SDL_IMAGE };
static BindingLibrary CurrentLibrary = BINDING_SDL3;
static bool IsIdentifierChar(char ch, bool first) {
    if (isalpha((unsigned char)ch) || ch == '_') return true;
    return !first && isdigit((unsigned char)ch);
}
static bool IsIdentifier(const String &text) {
    if (text.Empty() || !IsIdentifierChar(text[0], true)) return false;
    for (size_t i = 1; i < text.Length(); i++) if (!IsIdentifierChar(text[i], false)) return false;
    return true;
}
static bool IsPublicName(const String &name) {
    if (CurrentLibrary == BINDING_SDL_TTF) return name.StartsWith("TTF_") || name.StartsWith("SDL_TTF_");
    if (CurrentLibrary == BINDING_SDL_MIXER) return name.StartsWith("MIX_") || name.StartsWith("SDL_MIXER_");
    if (CurrentLibrary == BINDING_SDL_IMAGE) return name.StartsWith("IMG_") || name.StartsWith("SDL_IMAGE_");
    return name.StartsWith("SDL_") || name.StartsWith("SDLK_") || name.StartsWith("Uint") || name.StartsWith("Sint");
}
static void AddAlias(const String &name, const String &type) {
    if (!Aliases.Contains(name)) Aliases.Set(name, type);
}
static int FindMatching(const String &text, int start, char open, char close) {
    int depth = 0;
    for (int i = start; i < (int)text.Length(); i++) {
        if (text[i] == open) depth++;
        else if (text[i] == close && --depth == 0) return i;
    }
    return (int)text.Length() - 1;
}
static Vector<String> SplitFields(const String &body) {
    Vector<String> result;
    size_t start = 0;
    int parens = 0, brackets = 0, braces = 0;
    for (size_t i = 0; i < body.Length(); i++) {
        char ch = body[i];
        if (ch == '(') parens++;
        else if (ch == ')') parens--;
        else if (ch == '[') brackets++;
        else if (ch == ']') brackets--;
        else if (ch == '{') braces++;
        else if (ch == '}') braces--;
        else if (ch == ';' && parens == 0 && brackets == 0 && braces == 0) {
            String field = body.Substring(start, i - start).Trim();
            if (!field.Empty()) result.Add(field);
            start = i + 1;
        }
    }
    return result;
}
static Vector<String> SplitParameters(const String &text) {
    Vector<String> result;
    size_t start = 0;
    int parens = 0, brackets = 0;
    for (size_t i = 0; i < text.Length(); i++) {
        char ch = text[i];
        if (ch == '(') parens++;
        else if (ch == ')') parens--;
        else if (ch == '[') brackets++;
        else if (ch == ']') brackets--;
        else if (ch == ',' && parens == 0 && brackets == 0) {
            String item = text.Substring(start, i - start).Trim();
            if (!item.Empty()) result.Add(item);
            start = i + 1;
        }
    }
    String tail = text.Substring(start).Trim();
    if (!tail.Empty()) result.Add(tail);
    return result;
}
static String RemoveAttributes(const String &text) {
    String result;
    for (size_t i = 0; i < text.Length();) {
        if (text.Substring(i, 13) == "__attribute__" || text.Substring(i, 10) == "__declspec") {
            size_t length = text.Substring(i, 13) == "__attribute__" ? 13 : 10;
            size_t j = i + length;
            while (j < text.Length() && isspace((unsigned char)text[j])) j++;
            if (j < text.Length() && text[j] == '(') { i = (size_t)FindMatching(text, (int)j, '(', ')') + 1; continue; }
            i = j;
            continue;
        }
        result.Append(text[i++]);
    }
    return result;
}
static Vector<String> SplitStatements(const String &input) {
    String text = RemoveAttributes(input);
    Vector<String> result;
    size_t start = 0;
    int braces = 0, parens = 0, brackets = 0;
    for (size_t i = 0; i < text.Length(); i++) {
        char ch = text[i];
        if (ch == '{') braces++;
        else if (ch == '}') braces--;
        else if (ch == '(') parens++;
        else if (ch == ')') parens--;
        else if (ch == '[') brackets++;
        else if (ch == ']') brackets--;
        bool boundary = braces == 0 && parens == 0 && brackets == 0 && ch == ';';
        if (braces == 0 && parens == 0 && brackets == 0 && ch == '}') boundary = true;
        if (boundary) {
            String statement = text.Substring(start, i - start + 1).Trim().CollapseSpaces();
            if (!statement.Empty()) result.Add(statement);
            start = i + 1;
        }
    }
    return result;
}
static void ReadMacros(const String &includeDir) {
    Vector<String> names;
    if (CurrentLibrary == BINDING_SDL_TTF) {
        AddUnique(names, "SDL_ttf");
        AddUnique(names, "SDL_textengine");
    }
    else if (CurrentLibrary == BINDING_SDL_MIXER) {
        AddUnique(names, "SDL_mixer");
    }
    else if (CurrentLibrary == BINDING_SDL_IMAGE) {
        AddUnique(names, "SDL_image");
    }
    else {
        String aggregate = ReadFile(PathJoin(includeDir, "SDL.h"));
        size_t start = 0;
        while (start < aggregate.Length()) {
            int found = aggregate.Find("#include <SDL3/", start);
            if (found < 0) break;
            size_t nameStart = (size_t)found + 15;
            int end = aggregate.Find(".h>", nameStart);
            if (end < 0) break;
            AddUnique(names, aggregate.Substring(nameStart, end - nameStart));
            start = (size_t)end + 3;
        }
        AddUnique(names, "SDL_main");
        AddUnique(names, "SDL_revision");
    }
    for (size_t n = 0; n < names.Count(); n++) {
        if (names[n] == "SDL_oldnames") continue;
        String path = PathJoin(includeDir, (names[n] + ".h").c_str());
        FILE *file = fopen(path.c_str(), "rb");
        if (!file) {
            fprintf(stderr, "Unable to read header %s\n", path.c_str());
            exit(1);
        }
        fseek(file, 0, SEEK_END);
        long length = ftell(file);
        rewind(file);
        char *buffer = new char[length + 1];
        fread(buffer, 1, length, file);
        buffer[length] = 0;
        fclose(file);
        String text;
        text.AssignBytes(buffer, length);
        delete[] buffer;
        size_t lineStart = 0;
        while (lineStart < text.Length()) {
            int newline = text.Find('\n', lineStart);
            size_t lineEnd = newline < 0 ? text.Length() : (size_t)newline;
            String line = text.Substring(lineStart, lineEnd - lineStart).Trim();
            if (line.StartsWith("#define "))
            {
                size_t index = 8;
                while (index < line.Length() && (IsIdentifierChar(line[index], index == 8))) index++;
                String name = line.Substring(8, index - 8);
                if (IsPublicName(name) && (index >= line.Length() || line[index] != '('))
                {
                    String value = line.Substring(index).Trim();
                    while (value.EndsWith("\\") && newline >= 0)
                    {
                        value = value.Substring(0, value.Length() - 1).Trim();
                        lineStart = lineEnd + 1;
                        newline = text.Find('\n', lineStart);
                        lineEnd = newline < 0 ? text.Length() : (size_t)newline;
                        value += " " + text.Substring(lineStart, lineEnd - lineStart).Trim();
                    }
                    int comment = value.Find("/*");
                    if (comment >= 0) value = value.Substring(0, comment).Trim();
                    comment = value.Find("//");
                    if (comment >= 0) value = value.Substring(0, comment).Trim();
                    if (!value.Empty() && !value.StartsWith("__attribute__")) RawMacros.Set(name, value);
                }
            }
            if (newline < 0) break;
            lineStart = lineEnd + 1;
        }
    }
}
static bool ParseFunctionPointer(const String &statement, String &returnType, String &name, String &parameters, bool requireTypedef = true) {
    if (requireTypedef && (!statement.StartsWith("typedef ") || statement.Find('{') >= 0)) return false;
    int pointer = statement.Find("(*");
    if (pointer < 0) return false;
    size_t nameStart = (size_t)pointer + 2;
    while (nameStart < statement.Length() && isspace((unsigned char)statement[nameStart])) nameStart++;
    size_t nameEnd = nameStart;
    while (nameEnd < statement.Length() && IsIdentifierChar(statement[nameEnd], nameEnd == nameStart)) nameEnd++;
    int close = statement.Find(')', nameEnd);
    if (close < 0) return false;
    int args = statement.Find('(', close + 1);
    if (args < 0) return false;
    int argsEnd = FindMatching(statement, args, '(', ')');
    size_t prefixLength = requireTypedef ? 8 : 0;
    returnType = statement.Substring(prefixLength, pointer - prefixLength).Trim();
    name = statement.Substring(nameStart, nameEnd - nameStart);
    parameters = statement.Substring(args + 1, argsEnd - args - 1);
    return true;
}
static String MapType(String type) {
    type = type.Trim().CollapseSpaces();
    const char *qualifiers[] = {"const", "volatile", "restrict", "_Nonnull", "__restrict", "__restrict__"};
    String normalized;
    for (size_t i = 0; i < type.Length();) {
        if (IsIdentifierChar(type[i], true)) {
            size_t end = i + 1;
            while (end < type.Length() && IsIdentifierChar(type[end], false)) end++;
            String word = type.Substring(i, end - i);
            bool skip = false;
            for (size_t q = 0; q < sizeof(qualifiers) / sizeof(qualifiers[0]); q++) if (word == qualifiers[q]) skip = true;
            if (!skip) {
                if (!normalized.Empty() && !isspace((unsigned char)normalized[normalized.Length() - 1]) && normalized[normalized.Length() - 1] != '*') normalized += ' ';
                normalized += word;
            }
            i = end;
        } else normalized.Append(type[i++]);
    }
    type = normalized.Trim().CollapseSpaces().Replaced("_Bool", "bool");
    if (type.Contains("va_list") || type.Contains("__builtin_va_list")) return String();
    if (type.StartsWith("struct ")) type = type.Substring(7).Trim();
    else if (type.StartsWith("union ")) type = type.Substring(6).Trim();
    else if (type.StartsWith("enum ")) type = type.Substring(5).Trim();
    const char *mapping[][2] = {
        {"void", "void"}, {"bool", "bool"}, {"char", "char8"},
        {"signed char", "int8"}, {"unsigned char", "uint8"},
        {"short", "int16"}, {"short int", "int16"}, {"unsigned short", "uint16"}, {"unsigned short int", "uint16"},
        {"int", "int32"}, {"signed", "int32"}, {"signed int", "int32"}, {"unsigned", "uint32"}, {"unsigned int", "uint32"},
        {"long", "SDL_Long"}, {"long int", "SDL_Long"}, {"signed long", "SDL_Long"}, {"signed long int", "SDL_Long"},
        {"unsigned long", "SDL_ULong"}, {"unsigned long int", "SDL_ULong"},
        {"long long", "int64"}, {"long long int", "int64"}, {"signed long long", "int64"}, {"signed long long int", "int64"},
        {"unsigned long long", "uint64"}, {"unsigned long long int", "uint64"},
        {"float", "float"}, {"double", "double"}, {"long double", "double"},
        {"size_t", "SDL_Size"}, {"ptrdiff_t", "int"}, {"intptr_t", "int"}, {"uintptr_t", "uint"}, {"wchar_t", "SDL_WChar"},
        {"int8_t", "int8"}, {"uint8_t", "uint8"}, {"int16_t", "int16"}, {"uint16_t", "uint16"},
        {"int32_t", "int32"}, {"uint32_t", "uint32"}, {"int64_t", "int64"}, {"uint64_t", "uint64"}
    };
    for (size_t i = 0; i < sizeof(mapping) / sizeof(mapping[0]); i++) if (type == mapping[i][0]) return String(mapping[i][1]);
    if (type.EndsWith("*")) {
        String base = MapType(type.Substring(0, type.Length() - 1));
        if (!base.Empty()) return base + "*";
        return String();
    }
    return IsIdentifier(type) ? type : String();
}
static String SafeName(const String &name) {
    const char *reserved[] = {"abstract", "alignof", "as", "base", "bool", "break", "byte", "case", "catch", "checked", "class", "const", "continue", "decimal", "default", "delegate", "do", "double", "else", "enum", "event", "explicit", "extension", "extern", "false", "finally", "fixed", "float", "for", "foreach", "function", "goto", "if", "implicit", "in", "int", "interface", "internal", "is", "lock", "long", "namespace", "new", "null", "object", "operator", "out", "override", "params", "private", "protected", "public", "readonly", "ref", "repeat", "return", "sbyte", "sealed", "short", "sizeof", "source", "stackalloc", "static", "string", "struct", "switch", "this", "throw", "true", "try", "typeof", "uint", "ulong", "unchecked", "unsafe", "ushort", "using", "virtual", "void", "volatile", "while", "where"};
    for (size_t i = 0; i < sizeof(reserved) / sizeof(reserved[0]); i++) if (name == reserved[i]) return name + "_";
    return name;
}
static bool MapParameters(const String &text, String &result) {
    result = String();
    String trimmed = text.Trim();
    if (trimmed.Empty() || trimmed == "void") return true;
    Vector<String> parameters = SplitParameters(trimmed);
    int generated = 0;
    for (size_t i = 0; i < parameters.Count(); i++) {
        String parameter = parameters[i];
        if (parameter == "...") { if (i) result += ", "; result += "..."; continue; }
        if (parameter.Contains("va_list")) return false;
        String declaration = parameter;
        int bracket = declaration.Find('[');
        bool array = bracket >= 0;
        if (array) declaration = declaration.Substring(0, bracket).Trim();
        String wholeType = MapType(declaration);
        String name, type;
        if (!wholeType.Empty()) {
            name = String::Format("arg%d", generated++);
            type = wholeType;
        }
        else {
            size_t end = declaration.Length();
            while (end > 0 && isspace((unsigned char)declaration[end - 1])) end--;
            size_t nameEnd = end;
            while (nameEnd > 0 && IsIdentifierChar(declaration[nameEnd - 1], false)) nameEnd--;
            if (nameEnd == end) return false;
            name = SafeName(declaration.Substring(nameEnd, end - nameEnd));
            type = MapType(declaration.Substring(0, nameEnd).Trim());
            if (type.Empty()) return false;
        }
        if (array && !type.EndsWith("*")) type += "*";
        if (i) result += ", ";
        result += type.EndsWith("*") ? type + name : type + " " + name;
    }
    return true;
}
static String MapField(const String &field, const String &recordName) {
    String trimmed = field.Trim();
    int aggregateOpen = trimmed.Find('{');
    if (aggregateOpen >= 0) {
        String kind = trimmed.Substring(0, aggregateOpen).Trim();
        if (kind == "union" || kind == "struct") {
            int aggregateClose = FindMatching(trimmed, aggregateOpen, '{', '}');
            String name = trimmed.Substring(aggregateClose + 1).Trim();
            if (!IsIdentifier(name)) return String();
            String helperName = recordName + "_" + SafeName(name) + (kind == "union" ? "_union" : "_struct");
            bool exists = false;
            for (size_t i = 0; i < Records.Count(); i++) if (Records[i].Name == helperName) { exists = true; break; }
            if (!exists) {
                RecordDecl helper;
                helper.Name = helperName;
                helper.IsUnion = kind == "union";
                Vector<String> fields = SplitFields(trimmed.Substring(aggregateOpen + 1, aggregateClose - aggregateOpen - 1));
                for (size_t i = 0; i < fields.Count(); i++) {
                    String mapped = MapField(fields[i], helperName);
                    if (mapped.Empty()) AddUnique(Skipped, helperName + " field: " + fields[i].Trim());
                    else helper.Fields.Add(mapped);
                }
                Records.Add(helper);
            }
            return "public " + helperName + " " + SafeName(name) + ";";
        }
    }
    String returnType, callbackName, parameters, mappedParameters;
    if (ParseFunctionPointer(field, returnType, callbackName, parameters, false)) {
        String mappedReturn = MapType(returnType);
        if (mappedReturn.Empty() || !MapParameters(parameters, mappedParameters)) return String();
        return String("public function [CallingConvention(.Cdecl)] ") + mappedReturn + "(" + mappedParameters + ") " + SafeName(callbackName) + ";";
    }
    Vector<String> declarators = SplitParameters(field);
    if (declarators.Empty()) return String();
    String commonType;
    Vector<String> names, arrays;
    for (size_t i = 0; i < declarators.Count(); i++) {
        String declaration = declarators[i].Trim();
        String array;
        int bracket = declaration.Find('[');
        if (bracket >= 0) {
            int close = declaration.Find(']', bracket);
            if (close < 0) return String();
            String length = declaration.Substring(bracket + 1, close - bracket - 1).Trim();
            for (size_t c = 0; c < length.Length(); c++) if (!isdigit((unsigned char)length[c])) return String();
            array = "[" + length + "]";
            declaration = declaration.Substring(0, bracket).Trim();
        }
        size_t end = declaration.Length();
        while (end > 0 && isspace((unsigned char)declaration[end - 1])) end--;
        size_t nameStart = end;
        while (nameStart > 0 && IsIdentifierChar(declaration[nameStart - 1], false)) nameStart--;
        if (nameStart == end) return String();
        String name = SafeName(declaration.Substring(nameStart, end - nameStart));
        String type = declaration.Substring(0, nameStart).Trim();
        if (i == 0) commonType = type;
        if (!type.Empty() && type != commonType) return String();
        names.Add(name);
        arrays.Add(array);
    }
    String mappedBase = MapType(commonType);
    if (mappedBase.Empty()) return String();
    String result;
    for (size_t i = 0; i < names.Count(); i++) {
        if (i) result += " ";
        result += "public " + mappedBase + arrays[i] + " " + names[i] + ";";
    }
    return result;
}
class ExpressionParser
{
public:
    ExpressionParser(const String &text, const Dictionary<uint64_t> &symbols) : mText(text), mSymbols(symbols), mPosition(0) {}
    uint64_t Parse() {
        uint64_t value = ParseOr();
        if (Peek()) throw 1;
        return value;
    }
private:
    String mText;
    const Dictionary<uint64_t> &mSymbols;
    size_t mPosition;
    String Next() {
        while (mPosition < mText.Length() && isspace((unsigned char)mText[mPosition])) mPosition++;
        if (mPosition >= mText.Length()) throw 1;
        size_t start = mPosition;
        char ch = mText[mPosition];
        if (isalpha((unsigned char)ch) || ch == '_') {
            mPosition++;
            while (mPosition < mText.Length() && IsIdentifierChar(mText[mPosition], false)) mPosition++;
        }
        else if (isdigit((unsigned char)ch)) {
            mPosition++;
            while (mPosition < mText.Length() && (isalnum((unsigned char)mText[mPosition]))) mPosition++;
        }
        else if ((mPosition + 1 < mText.Length()) && ((ch == '<' && mText[mPosition + 1] == '<') || (ch == '>' && mText[mPosition + 1] == '>')))
            mPosition += 2;
        else if (strchr("()+-*/%&^~|", ch)) mPosition++;
        else throw 1;
        return mText.Substring(start, mPosition - start);
    }
    bool Peek(const char *token = NULL) {
        size_t saved = mPosition;
        try {
            String value = Next();
            mPosition = saved;
            return token == NULL || value == token;
        }
        catch (...) { mPosition = saved; return false; }
    }
    uint64_t ParseOr() { uint64_t v = ParseXor(); while (Peek("|")) { Next(); v |= ParseXor(); } return v; }
    uint64_t ParseXor() { uint64_t v = ParseAnd(); while (Peek("^")) { Next(); v ^= ParseAnd(); } return v; }
    uint64_t ParseAnd() { uint64_t v = ParseShift(); while (Peek("&")) { Next(); v &= ParseShift(); } return v; }
    uint64_t ParseShift() {
        uint64_t v = ParseAdd();
        while (Peek("<<") || Peek(">>")) { String op = Next(); uint64_t r = ParseAdd(); v = op == "<<" ? v << (int)r : v >> (int)r; }
        return v;
    }
    uint64_t ParseAdd() { uint64_t v = ParseMul(); while (Peek("+") || Peek("-")) { String op = Next(); uint64_t r = ParseMul(); v = op == "+" ? v + r : v - r; } return v; }
    uint64_t ParseMul() {
        uint64_t v = ParseUnary();
        while (Peek("*") || Peek("/") || Peek("%")) { String op = Next(); uint64_t r = ParseUnary(); v = op == "*" ? v * r : op == "/" ? v / r : v % r; }
        return v;
    }
    uint64_t ParseUnary() {
        if (Peek("-")) { Next(); return 0 - ParseUnary(); }
        if (Peek("+")) { Next(); return ParseUnary(); }
        if (Peek("~")) { Next(); return ~ParseUnary(); }
        return ParsePrimary();
    }
    uint64_t ParsePrimary() {
        String token = Next();
        if (token == "(") { uint64_t v = ParseOr(); if (Next() != ")") throw 1; return v; }
        if (isdigit((unsigned char)token[0])) {
            String number = token;
            while (!number.Empty() && strchr("uUlL", number[number.Length() - 1])) number = number.Substring(0, number.Length() - 1);
            char *end = NULL;
            uint64_t value = strtoull(number.c_str(), &end, 0);
            if (!end || *end) throw 1;
            return value;
        }
        const uint64_t *value = mSymbols.Get(token);
        if (!value) throw 1;
        return *value;
    }
};
static bool IsCastType(const String &text) {
    return !MapType(text.Trim()).Empty();
}
// Function-like helper macros that appear in constant definitions (SDL_UINT64_C(0x20), SDL_BUTTON_MASK(x)).
static String ExpandValueMacros(const String &input) {
    String text = input.Trim();
    if (text.StartsWith("SDL_BUTTON_MASK(") && text.EndsWith(")")) text = "(1 << (-1 + " + text.Substring(16) + ")";
    const char *wrappers[] = {"SDL_UINT64_C", "SDL_SINT64_C", "SDL_UINT32_C", "SDL_SINT32_C"};
    for (size_t i = 0; i < sizeof(wrappers) / sizeof(wrappers[0]); i++) text = text.Replaced(wrappers[i], "");
    return text;
}
static bool TryEvaluate(const String &expression, uint64_t &value) {
    try {
        String text = ExpandValueMacros(expression);
        bool changed = true;
        while (changed) {
            changed = false;
            for (size_t i = 0; i < text.Length(); i++)
            {
                if (text[i] != '(') continue;
                int close = FindMatching(text, (int)i, '(', ')');
                if (close < 0) break;
                String inner = text.Substring(i + 1, close - i - 1).Trim();
                if (!inner.Empty() && inner.Find('(') < 0 && IsCastType(inner))
                {
                    text = text.Substring(0, i) + text.Substring(close + 1);
                    changed = true;
                    break;
                }
            }
        }
        if (text.StartsWith("SDL_VERSIONNUM(") && text.EndsWith(")")) {
            int close = FindMatching(text, 14, '(', ')');
            if (close == (int)text.Length() - 1) {
                Vector<String> arguments = SplitParameters(text.Substring(15, close - 15));
                if (arguments.Count() == 3) {
                    const uint64_t *major = Values.Get(arguments[0].Trim());
                    const uint64_t *minor = Values.Get(arguments[1].Trim());
                    const uint64_t *patch = Values.Get(arguments[2].Trim());
                    if (major && minor && patch) {
                        value = *major * 1000000 + *minor * 1000 + *patch;
                        return true;
                    }
                }
            }
        }
        ExpressionParser parser(text, Values);
        value = parser.Parse();
        return true;
    }
    catch (...) { value = 0; return false; }
}
static void ParseEnum(const String &name, const String &body) {
    EnumDecl declaration;
    declaration.Name = name;
    uint64_t next = 0;
    bool negative = false;
    Vector<String> fields = SplitParameters(body);
    for (size_t i = 0; i < fields.Count(); i++) {
        String entry = fields[i].Trim();
        int equals = entry.Find('=');
        String entryName = (equals >= 0 ? entry.Substring(0, equals) : entry).Trim();
        String expression = equals >= 0 ? entry.Substring(equals + 1).Trim() : String();
        if (!IsIdentifier(entryName)) { AddUnique(Skipped, name + " entry: " + entry); continue; }
        uint64_t value;
        if (equals < 0) value = next;
        else {
            if (!TryEvaluate(expression, value)) {
                AddUnique(Skipped, name + " value: " + entry);
                continue;
            }
        }
        EnumEntry item;
        item.Name = entryName;
        item.Expression = expression;
        item.Value = value;
        item.Explicit = equals >= 0;
        declaration.Entries.Add(item);
        AddUnique(EnumValues, entryName);
        Values.Set(entryName, value);
        next = value + 1;
        if (!expression.Empty() && expression[0] == '-') negative = true;
        if (value > INT32_MAX && !negative) declaration.Unsigned = true;
    }
    if (negative) declaration.Unsigned = false;
    bool exists = false;
    for (size_t i = 0; i < Enums.Count(); i++) if (Enums[i].Name == name) { exists = true; break; }
    if (!exists) Enums.Add(declaration);
}
static void ParseStatement(const String &statement) {
    if (statement.Empty()) return;
    if (statement.StartsWith("static inline ")) {
        int args = statement.Find('(');
        if (args >= 0) {
            size_t end = args;
            while (end > 0 && isspace((unsigned char)statement[end - 1])) end--;
            size_t start = end;
            while (start > 0 && IsIdentifierChar(statement[start - 1], false)) start--;
            String name = statement.Substring(start, end - start);
            if (IsPublicName(name)) AddUnique(Skipped, "inline function: " + name);
        }
        return;
    }
    String returnType, callbackName, parameters, mappedParameters;
    if (ParseFunctionPointer(statement, returnType, callbackName, parameters)) {
        if (!IsPublicName(callbackName)) return;
        String mappedReturn = MapType(returnType);
        if (mappedReturn.Empty() || !MapParameters(parameters, mappedParameters)) { AddUnique(Skipped, "typedef: " + callbackName); return; }
        AddAlias(callbackName, String("function [CallingConvention(.Cdecl)] ") + mappedReturn + "(" + mappedParameters + ")");
        return;
    }
    size_t recordStart = statement.StartsWith("typedef ") ? 8 : 0;
    size_t kindEnd = recordStart;
    while (kindEnd < statement.Length() && IsIdentifierChar(statement[kindEnd], kindEnd == recordStart)) kindEnd++;
    String kind = statement.Substring(recordStart, kindEnd - recordStart);
    if (kind == "struct" || kind == "union" || kind == "enum") {
        int open = statement.Find('{', recordStart);
        int close = open >= 0 ? FindMatching(statement, open, '{', '}') : -1;
        if (open >= 0 && close >= 0) {
            String prefix = statement.Substring(recordStart + kind.Length(), open - recordStart - kind.Length()).Trim();
            String tag = prefix;
            String alias = statement.Substring(close + 1).Trim();
            if (alias.EndsWith(";")) alias = alias.Substring(0, alias.Length() - 1).Trim();
            String name = alias.Empty() ? tag : alias;
            if (!IsPublicName(name)) return;
            if (kind == "enum") { ParseEnum(name, statement.Substring(open + 1, close - open - 1)); return; }
            if (!tag.Empty()) AddUnique(RecordTags, tag);
            AddUnique(DefinedRecords, name);
            RecordDecl declaration;
            declaration.Name = name;
            declaration.IsUnion = kind == "union";
            Vector<String> fields = SplitFields(statement.Substring(open + 1, close - open - 1));
            for (size_t i = 0; i < fields.Count(); i++)
            {
                String mapped = MapField(fields[i], declaration.Name);
                if (mapped.Empty()) AddUnique(Skipped, name + " field: " + fields[i].Trim());
                else declaration.Fields.Add(mapped);
            }
            bool exists = false;
            for (size_t r = 0; r < Records.Count(); r++) if (Records[r].Name == name) { exists = true; break; }
            if (!exists) Records.Add(declaration);
            return;
        }
    }
    int scan = 0;
    while ((scan = statement.Find("struct ", scan)) >= 0) {
        size_t start = (size_t)scan + 7, end = start;
        while (end < statement.Length() && IsIdentifierChar(statement[end], end == start)) end++;
        String tag = statement.Substring(start, end - start);
        if (IsPublicName(tag)) AddUnique(RecordTags, tag);
        scan = (int)end;
    }
    while ((scan = statement.Find("union ", scan)) >= 0) {
        size_t start = (size_t)scan + 6, end = start;
        while (end < statement.Length() && IsIdentifierChar(statement[end], end == start)) end++;
        String tag = statement.Substring(start, end - start);
        if (IsPublicName(tag) || (CurrentLibrary == BINDING_SDL3 && tag == "_XEvent")) AddUnique(RecordTags, tag == "_XEvent" ? "XEvent" : tag);
        scan = (int)end;
    }
    if (statement.StartsWith("typedef ")) {
        String body = statement.Substring(8).Trim();
        if (body.EndsWith(";")) body = body.Substring(0, body.Length() - 1).Trim();
        size_t end = body.Length();
        while (end > 0 && isspace((unsigned char)body[end - 1])) end--;
        size_t start = end;
        while (start > 0 && IsIdentifierChar(body[start - 1], false)) start--;
        if (start == end) return;
        String name = body.Substring(start, end - start);
        if (!IsPublicName(name)) return;
        String type = body.Substring(0, start).Trim();
        if (type == "struct " + name || type == "union " + name || type == "enum " + name) { AddUnique(RecordTags, name); return; }
        if (name == "XEvent" && (type == "union _XEvent" || type == "struct _XEvent")) { AddUnique(RecordTags, name); return; }
        String mapped = MapType(type);
        if (mapped.Empty()) AddUnique(Skipped, "typedef: " + name);
        else AddAlias(name, mapped);
        return;
    }
    if (statement.StartsWith("extern ")) {
        int open = statement.Find('(');
        if (open < 0) return;
        size_t nameEnd = open;
        while (nameEnd > 7 && isspace((unsigned char)statement[nameEnd - 1])) nameEnd--;
        size_t nameStart = nameEnd;
        while (nameStart > 7 && IsIdentifierChar(statement[nameStart - 1], false)) nameStart--;
        String name = statement.Substring(nameStart, nameEnd - nameStart);
        if (!IsPublicName(name) || (CurrentLibrary == BINDING_SDL3 && name == "SDL_main")) return;
        int close = FindMatching(statement, open, '(', ')');
        String mappedReturn = MapType(statement.Substring(7, nameStart - 7).Trim());
        String mappedParameters;
        if (mappedReturn.Empty() || !MapParameters(statement.Substring(open + 1, close - open - 1), mappedParameters)) { AddUnique(Skipped, "function: " + name); return; }
        bool exists = false;
        for (size_t i = 0; i < Functions.Count(); i++) if (Functions[i].Name == name) { exists = true; break; }
        if (exists) return;
        FunctionDecl function;
        function.Name = name;
        function.ReturnType = mappedReturn;
        function.Parameters = SplitParameters(mappedParameters);
        Functions.Add(function);
    }
}
static void ResolveMacros() {
    Vector<String> pending = RawMacros.Keys();
    while (!pending.Empty()) {
        Vector<String> next;
        for (size_t i = 0; i < pending.Count(); i++) {
            const String &name = pending[i];
            if (EnumValues.Contains(name)) continue;
            String value = (*RawMacros.Get(name)).Trim();
            if (value == "true" || value == "false") {
                AddUnique(EmittedConstants, name);
                Values.Set(name, value == "true" ? 1 : 0);
                continue;
            }
            if (value.Length() >= 2 && value[0] == '"' && value[value.Length() - 1] == '"') {
                AddUnique(EmittedConstants, name);
                continue;
            }
            uint64_t number;
            if (TryEvaluate(value, number)) { AddUnique(EmittedConstants, name); Values.Set(name, number); }
            else next.Add(name);
        }
        if (next.Count() == pending.Count()) break;
        pending = next;
    }
}
static String SignedValue(uint64_t value, bool &negative) {
    negative = false;
    if (value <= INT64_MAX) return String::Format("%llu", (unsigned long long)value);
    negative = true;
    return String::Format("-%llu", (unsigned long long)(0 - value));
}
static bool IsStringMacro(const String &raw) {
    String value = raw.Trim();
    return value.Length() >= 2 && value[0] == '"' && value[value.Length() - 1] == '"';
}
static void Generate(const String &outputPath, const String &root) {
    String output;
    if (CurrentLibrary == BINDING_SDL_TTF) {
        output += "// Generated from SDL_ttf 3.2.2 C headers by tools/GenerateBindings.cpp.\n";
        output += "// Do not edit by hand. Source: https://github.com/libsdl-org/SDL_ttf/tree/release-3.2.2\n";
        output += "using System;\n\nnamespace SDL3\n{\n";
    }
    else if (CurrentLibrary == BINDING_SDL_MIXER) {
        output += "// Generated from SDL_mixer 3.2.4 C headers by tools/GenerateBindings.cpp.\n";
        output += "// Do not edit by hand. Source: https://github.com/libsdl-org/SDL_mixer/tree/release-3.2.4\n";
        output += "using System;\n\nnamespace SDL3\n{\n";
    }
    else if (CurrentLibrary == BINDING_SDL_IMAGE) {
        output += "// Generated from SDL_image 3.4.8 C headers by tools/GenerateBindings.cpp.\n";
        output += "// Do not edit by hand. Source: https://github.com/libsdl-org/SDL_image/tree/release-3.4.8\n";
        output += "using System;\n\nnamespace SDL3\n{\n";
    }
    else {
        output += "// Generated from SDL3 3.4.20 C headers by tools/GenerateBindings.cpp.\n";
        output += "// Do not edit by hand. Source: https://github.com/libsdl-org/SDL/tree/release-3.4.20\n";
        output += "using System;\n\nnamespace SDL3\n{\n";
        output += "#if BF_PLATFORM_WINDOWS\npublic typealias SDL_WChar = char16;\n#else\npublic typealias SDL_WChar = char32;\n#endif\n";
        output += "#if BF_64_BIT\npublic typealias SDL_Size = uint64;\n#else\npublic typealias SDL_Size = uint32;\n#endif\n#if BF_PLATFORM_WINDOWS\npublic typealias SDL_Long = int32;\npublic typealias SDL_ULong = uint32;\n#elif BF_64_BIT\npublic typealias SDL_Long = int64;\npublic typealias SDL_ULong = uint64;\n#else\npublic typealias SDL_Long = int32;\npublic typealias SDL_ULong = uint32;\n#endif\npublic struct XEvent;\n\n";
    }
    Vector<String> aliasNames = Aliases.Keys();
    aliasNames.Sort();
    Vector<String> enumNames, recordNames, functionNames;
    for (size_t i = 0; i < Enums.Count(); i++) enumNames.Add(Enums[i].Name);
    for (size_t i = 0; i < Records.Count(); i++) recordNames.Add(Records[i].Name);
    for (size_t i = 0; i < Functions.Count(); i++) functionNames.Add(Functions[i].Name);
    enumNames.Sort(); recordNames.Sort(); functionNames.Sort();
    for (size_t i = 0; i < aliasNames.Count(); i++) {
        bool defined = DefinedRecords.Contains(aliasNames[i]) || enumNames.Contains(aliasNames[i]);
        if (!defined) output += "public typealias " + aliasNames[i] + " = " + *Aliases.Get(aliasNames[i]) + ";\n";
    }
    output += "\n";
    Vector<String> opaque = RecordTags;
    opaque.Sort();
    for (size_t i = 0; i < opaque.Count(); i++) if (!DefinedRecords.Contains(opaque[i])) output += "public struct " + opaque[i] + ";\n";
    output += "\n";
    for (size_t i = 0; i < Enums.Count(); i++) {
        EnumDecl *declaration = NULL;
        for (size_t j = 0; j < Enums.Count(); j++) if (Enums[j].Name == enumNames[i]) { declaration = &Enums[j]; break; }
        output += "[AllowDuplicates]\npublic enum " + declaration->Name + " : " + (declaration->Unsigned ? "uint32" : "int32") + "\n{\n";
        for (size_t j = 0; j < declaration->Entries.Count(); j++) {
            const EnumEntry &entry = declaration->Entries[j];
            String value;
            if (declaration->Unsigned) value = String::Format("%llu", (unsigned long long)entry.Value);
            else {
                bool negative = false;
                value = SignedValue(entry.Value, negative);
            }
            output += "\t" + entry.Name + " = " + value + ",\n";
        }
        output += "}\n\n";
    }
    for (size_t i = 0; i < Records.Count(); i++) {
        RecordDecl *declaration = NULL;
        for (size_t j = 0; j < Records.Count(); j++) if (Records[j].Name == recordNames[i]) { declaration = &Records[j]; break; }
        output += declaration->IsUnion ? "[CRepr, Union]\n" : "[CRepr]\n";
        output += "public struct " + declaration->Name + "\n{\n";
        for (size_t j = 0; j < declaration->Fields.Count(); j++) output += "\t" + declaration->Fields[j] + "\n";
        output += "}\n\n";
    }
    output += CurrentLibrary == BINDING_SDL_TTF ? "public static class TTF\n{\n" :
        CurrentLibrary == BINDING_SDL_MIXER ? "public static class MIX\n{\n" :
        CurrentLibrary == BINDING_SDL_IMAGE ? "public static class IMG\n{\n" : "public static class SDL\n{\n";
    Vector<String> constantNames = EmittedConstants;
    constantNames.Sort();
    for (size_t i = 0; i < constantNames.Count(); i++) {
        const String &name = constantNames[i];
        if (EnumValues.Contains(name)) continue;
        String raw = *RawMacros.Get(name);
        if (IsStringMacro(raw)) { output += "\tpublic const String " + name + " = " + raw.Trim() + ";\n"; continue; }
        const uint64_t *number = Values.Get(name);
        if (!number) continue;
        String value, type;
        if (raw.Trim() == "true" || raw.Trim() == "false") { type = "bool"; value = raw.Trim(); }
        else if (name == "SDL_MIN_SINT64" || name == "SDL_MIN_TIME") { type = "int64"; value = "int64.MinValue"; }
        else if (raw.Trim()[0] == '-') {
            bool negative = false;
            value = SignedValue(*number, negative);
            type = negative && *number <= UINT32_MAX ? "int32" : "int64";
        }
        else if (*number > UINT32_MAX) { type = "uint64"; value = String::Format("%llu", (unsigned long long)*number); }
        else if (*number > INT32_MAX) { type = "uint32"; value = String::Format("%llu", (unsigned long long)*number); }
        else { type = "int32"; value = String::Format("%llu", (unsigned long long)*number); }
        output += "\tpublic const " + type + " " + name + " = " + value + ";\n";
    }
    output += "\n";
    for (size_t i = 0; i < Functions.Count(); i++) {
        FunctionDecl *function = NULL;
        for (size_t j = 0; j < Functions.Count(); j++) if (Functions[j].Name == functionNames[i]) { function = &Functions[j]; break; }
        output += "\t[CLink, CallingConvention(.Cdecl)]\n";
        output += "\tpublic static extern " + function->ReturnType + " " + function->Name + "(" + Join(function->Parameters, ", ") + ");\n";
    }
    output += "}\n}\n";
    WriteFile(outputPath, output);
    String report;
    Skipped.Sort();
    for (size_t i = 0; i < Skipped.Count(); i++) report += Skipped[i] + "\n";
    const Vector<String> &macroNames = RawMacros.Keys();
    Vector<String> unresolved;
    for (size_t i = 0; i < macroNames.Count(); i++) if (!EmittedConstants.Contains(macroNames[i])) unresolved.Add(macroNames[i]);
    unresolved.Sort();
    for (size_t i = 0; i < unresolved.Count(); i++) report += "macro: " + unresolved[i] + " = " + *RawMacros.Get(unresolved[i]) + "\n";
    String reportPath = CurrentLibrary == BINDING_SDL_TTF ? "build\\ttf-binding-report.txt" :
        CurrentLibrary == BINDING_SDL_MIXER ? "build\\mixer-binding-report.txt" :
        CurrentLibrary == BINDING_SDL_IMAGE ? "build\\image-binding-report.txt" : "build\\binding-report.txt";
    WriteFile(PathJoin(root, reportPath.c_str()), report);
    printf("Generated %zu aliases, %zu enums, %zu records, %zu functions, %zu constants.\n", Aliases.Count(), Enums.Count(), Records.Count(), Functions.Count(), EmittedConstants.Count());
    printf("Skipped declarations: %zu\n", Skipped.Count());
}
int main(int argc, char **argv) {
    String root = argc > 1 ? String(argv[1]) : String(".");
    CurrentLibrary = argc > 2 && strcmp(argv[2], "ttf") == 0 ? BINDING_SDL_TTF :
        argc > 2 && strcmp(argv[2], "mixer") == 0 ? BINDING_SDL_MIXER :
        argc > 2 && strcmp(argv[2], "image") == 0 ? BINDING_SDL_IMAGE : BINDING_SDL3;
    String includeDir = PathJoin(root, CurrentLibrary == BINDING_SDL_TTF
        ? "third_party\\SDL_ttf\\include\\SDL3_ttf"
        : CurrentLibrary == BINDING_SDL_MIXER
        ? "third_party\\SDL_mixer\\include\\SDL3_mixer"
        : CurrentLibrary == BINDING_SDL_IMAGE
        ? "third_party\\SDL_image\\include\\SDL3_image"
        : "third_party\\SDL3\\include\\SDL3");
    String astDir = PathJoin(root, "build\\ast");
    String sourceDir = PathJoin(root, "src");
    ReadMacros(includeDir);
    String declarations = CurrentLibrary == BINDING_SDL_TTF
        ? ReadFile(PathJoin(astDir, "ttf-print.c"))
        : CurrentLibrary == BINDING_SDL_MIXER
        ? ReadFile(PathJoin(astDir, "mixer-print.c"))
        : CurrentLibrary == BINDING_SDL_IMAGE
        ? ReadFile(PathJoin(astDir, "image-print.c"))
        : ReadFile(PathJoin(astDir, "sdl3-print.c")) + "\n" + ReadFile(PathJoin(astDir, "main-print.c"));
    Vector<String> statements = SplitStatements(declarations);
    for (size_t i = 0; i < statements.Count(); i++) ParseStatement(statements[i]);
    ResolveMacros();
    String outputName = CurrentLibrary == BINDING_SDL_TTF ? "SDL_ttf.bf" :
        CurrentLibrary == BINDING_SDL_MIXER ? "SDL_mixer.bf" :
        CurrentLibrary == BINDING_SDL_IMAGE ? "SDL_image.bf" : "SDL3.bf";
    Generate(PathJoin(sourceDir, outputName.c_str()), root);
    return 0;
}
