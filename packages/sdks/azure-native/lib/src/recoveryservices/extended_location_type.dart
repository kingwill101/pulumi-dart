import 'package:pulumi/pulumi.dart' as pulumi;

/// The extended location type.
enum ExtendedLocationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEdgeZone("EdgeZone");

  static ExtendedLocationType fromValue(String value) => switch (value) {
    "EdgeZone" => .valueEdgeZone,
    _ => throw ArgumentError('Unknown ExtendedLocationType value: $value'),
  };
}
