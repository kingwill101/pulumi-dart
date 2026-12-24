import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom image source type.
enum ImageSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueVHD("VHD");

  static ImageSource fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "VHD" => .valueVHD,
    _ => throw ArgumentError('Unknown ImageSource value: $value'),
  };
}
