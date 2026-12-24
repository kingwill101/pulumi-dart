import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Immutable. The type of the zone.
enum ZoneType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  raw("RAW"),
  curated("CURATED");

  static ZoneType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "RAW" => .raw,
    "CURATED" => .curated,
    _ => throw ArgumentError('Unknown ZoneType value: $value'),
  };
}
