import 'package:pulumi/pulumi.dart' as pulumi;

/// The tag or digest type.
enum AkriConnectorsTagDigestType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tag("Tag"),
  digest("Digest");

  static AkriConnectorsTagDigestType fromValue(String value) => switch (value) {
    "Tag" => .tag,
    "Digest" => .digest,
    _ => throw ArgumentError(
      'Unknown AkriConnectorsTagDigestType value: $value',
    ),
  };
}
