import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the image used to create this disk. The default and only valid value is RAW.
enum ImageSourceTypeComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  raw("RAW");

  static ImageSourceTypeComputeV1 fromValue(String value) => switch (value) {
    "RAW" => .raw,
    _ => throw ArgumentError('Unknown ImageSourceTypeComputeV1 value: $value'),
  };
}
