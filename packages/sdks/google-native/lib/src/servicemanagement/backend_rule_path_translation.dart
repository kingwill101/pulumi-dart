import 'package:pulumi/pulumi.dart' as pulumi;

enum BackendRulePathTranslation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pathTranslationUnspecified("PATH_TRANSLATION_UNSPECIFIED"),
  constantAddress("CONSTANT_ADDRESS"),
  appendPathToAddress("APPEND_PATH_TO_ADDRESS");

  static BackendRulePathTranslation fromValue(String value) => switch (value) {
    "PATH_TRANSLATION_UNSPECIFIED" => .pathTranslationUnspecified,
    "CONSTANT_ADDRESS" => .constantAddress,
    "APPEND_PATH_TO_ADDRESS" => .appendPathToAddress,
    _ => throw ArgumentError(
      'Unknown BackendRulePathTranslation value: $value',
    ),
  };
}
