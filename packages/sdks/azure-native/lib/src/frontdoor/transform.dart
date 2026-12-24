import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes what transforms are applied before matching
enum Transform(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  lowercase("Lowercase"),
  uppercase("Uppercase"),
  trim("Trim"),
  urlDecode("UrlDecode"),
  urlEncode("UrlEncode"),
  removeNulls("RemoveNulls");

  static Transform fromValue(String value) => switch (value) {
    "Lowercase" => .lowercase,
    "Uppercase" => .uppercase,
    "Trim" => .trim,
    "UrlDecode" => .urlDecode,
    "UrlEncode" => .urlEncode,
    "RemoveNulls" => .removeNulls,
    _ => throw ArgumentError('Unknown Transform value: $value'),
  };
}
