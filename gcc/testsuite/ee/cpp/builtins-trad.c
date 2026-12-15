/* Builtin macros and assertions, traditional.  ARGS: -traditional */
a __STDC__ b __STDC_VERSION__ c __GNUC__ d __GNUC_MINOR__ e __cplusplus f __SIZE_TYPE__ g __PTRDIFF_TYPE__ h __WCHAR_TYPE__ i __USER_LABEL_PREFIX__ j __REGISTER_PREFIX__ k __VERSION__ l __mips m __OPTIMIZE__ n __BASE_FILE__ o __INCLUDE_LEVEL__ p __STRICT_ANSI__ q __HAVE_BUILTIN_SETJMP__ r __GNUG__ s __LANGUAGE_C t __R5900__ u __EXCEPTIONS v __CHAR_UNSIGNED__ w __LINE__ x __FILE__ y __ELF__ z __mips_eabi
#if #cpu(mips) || #machine(mips) || #system(unix)
asserted
#endif
