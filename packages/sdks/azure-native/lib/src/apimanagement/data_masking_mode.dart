import 'package:pulumi/pulumi.dart' as pulumi;

/// Data masking mode.
enum DataMaskingMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMask("Mask"),
  valueHide("Hide");

  static DataMaskingMode fromValue(String value) => switch (value) {
    "Mask" => .valueMask,
    "Hide" => .valueHide,
    _ => throw ArgumentError('Unknown DataMaskingMode value: $value'),
  };
}
