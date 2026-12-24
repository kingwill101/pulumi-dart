import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the image used to create this disk. The default and only valid value is RAW.
enum ImageSourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  raw("RAW");

  static ImageSourceType fromValue(String value) => switch (value) {
    "RAW" => .raw,
    _ => throw ArgumentError('Unknown ImageSourceType value: $value'),
  };
}
