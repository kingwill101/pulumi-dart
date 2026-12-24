import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of a Kusto offering.
enum KustoOfferingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  adx("adx"),
  free("free"),
  fabric("fabric");

  static KustoOfferingType fromValue(String value) => switch (value) {
    "adx" => .adx,
    "free" => .free,
    "fabric" => .fabric,
    _ => throw ArgumentError('Unknown KustoOfferingType value: $value'),
  };
}
