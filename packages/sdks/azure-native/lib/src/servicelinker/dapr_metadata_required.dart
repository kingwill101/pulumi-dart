import 'package:pulumi/pulumi.dart' as pulumi;

/// The value indicating whether the metadata is required or not
enum DaprMetadataRequired(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("true"),
  valueFalse("false");

  static DaprMetadataRequired fromValue(String value) => switch (value) {
    "true" => .valueTrue,
    "false" => .valueFalse,
    _ => throw ArgumentError('Unknown DaprMetadataRequired value: $value'),
  };
}
