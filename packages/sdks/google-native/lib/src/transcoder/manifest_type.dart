import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Type of the manifest.
enum ManifestType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  manifestTypeUnspecified("MANIFEST_TYPE_UNSPECIFIED"),
  hls("HLS"),
  dash("DASH");

  static ManifestType fromValue(String value) => switch (value) {
    "MANIFEST_TYPE_UNSPECIFIED" => .manifestTypeUnspecified,
    "HLS" => .hls,
    "DASH" => .dash,
    _ => throw ArgumentError('Unknown ManifestType value: $value'),
  };
}
