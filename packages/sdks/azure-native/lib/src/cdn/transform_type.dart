import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes what transforms were applied before matching.
enum TransformType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  lowercase("Lowercase"),
  uppercase("Uppercase"),
  trim("Trim"),
  urlDecode("UrlDecode"),
  urlEncode("UrlEncode"),
  removeNulls("RemoveNulls");

  static TransformType fromValue(String value) => switch (value) {
    "Lowercase" => .lowercase,
    "Uppercase" => .uppercase,
    "Trim" => .trim,
    "UrlDecode" => .urlDecode,
    "UrlEncode" => .urlEncode,
    "RemoveNulls" => .removeNulls,
    _ => throw ArgumentError('Unknown TransformType value: $value'),
  };
}
