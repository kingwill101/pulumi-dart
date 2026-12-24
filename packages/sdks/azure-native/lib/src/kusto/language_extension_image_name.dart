import 'package:pulumi/pulumi.dart' as pulumi;

/// The language extension image name.
enum LanguageExtensionImageName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueR("R"),
  valuePython365("Python3_6_5"),
  valuePython3108("Python3_10_8"),
  valuePython3108DL("Python3_10_8_DL"),
  valuePythonCustomImage("PythonCustomImage"),
  valuePython3117("Python3_11_7"),
  valuePython3117DL("Python3_11_7_DL");

  static LanguageExtensionImageName fromValue(String value) => switch (value) {
    "R" => .valueR,
    "Python3_6_5" => .valuePython365,
    "Python3_10_8" => .valuePython3108,
    "Python3_10_8_DL" => .valuePython3108DL,
    "PythonCustomImage" => .valuePythonCustomImage,
    "Python3_11_7" => .valuePython3117,
    "Python3_11_7_DL" => .valuePython3117DL,
    _ => throw ArgumentError(
      'Unknown LanguageExtensionImageName value: $value',
    ),
  };
}
