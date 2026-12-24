import 'package:pulumi/pulumi.dart' as pulumi;

/// The language extension name.
enum LanguageExtensionName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePYTHON("PYTHON"),
  valueR("R");

  static LanguageExtensionName fromValue(String value) => switch (value) {
    "PYTHON" => .valuePYTHON,
    "R" => .valueR,
    _ => throw ArgumentError('Unknown LanguageExtensionName value: $value'),
  };
}
