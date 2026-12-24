import 'package:pulumi/pulumi.dart' as pulumi;

/// The encoding of the stream being received.
enum StreamEncodingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nop("nop"),
  utf8("utf-8"),
  utf16le("utf-16le"),
  utf16be("utf-16be"),
  ascii("ascii"),
  big5("big5");

  static StreamEncodingType fromValue(String value) => switch (value) {
    "nop" => .nop,
    "utf-8" => .utf8,
    "utf-16le" => .utf16le,
    "utf-16be" => .utf16be,
    "ascii" => .ascii,
    "big5" => .big5,
    _ => throw ArgumentError('Unknown StreamEncodingType value: $value'),
  };
}
