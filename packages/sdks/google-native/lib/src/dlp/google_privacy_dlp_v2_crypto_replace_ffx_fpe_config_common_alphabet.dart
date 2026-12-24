import 'package:pulumi/pulumi.dart' as pulumi;

/// Common alphabets.
enum GooglePrivacyDlpV2CryptoReplaceFfxFpeConfigCommonAlphabet(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  ffxCommonNativeAlphabetUnspecified("FFX_COMMON_NATIVE_ALPHABET_UNSPECIFIED"),
  numeric("NUMERIC"),
  hexadecimal("HEXADECIMAL"),
  upperCaseAlphaNumeric("UPPER_CASE_ALPHA_NUMERIC"),
  alphaNumeric("ALPHA_NUMERIC");

  static GooglePrivacyDlpV2CryptoReplaceFfxFpeConfigCommonAlphabet fromValue(
    String value,
  ) => switch (value) {
    "FFX_COMMON_NATIVE_ALPHABET_UNSPECIFIED" =>
      .ffxCommonNativeAlphabetUnspecified,
    "NUMERIC" => .numeric,
    "HEXADECIMAL" => .hexadecimal,
    "UPPER_CASE_ALPHA_NUMERIC" => .upperCaseAlphaNumeric,
    "ALPHA_NUMERIC" => .alphaNumeric,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2CryptoReplaceFfxFpeConfigCommonAlphabet value: $value',
    ),
  };
}
