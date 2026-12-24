import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the extended location.
enum ExtendedLocationTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEdgeZone("EdgeZone");

  static ExtendedLocationTypes fromValue(String value) => switch (value) {
    "EdgeZone" => .valueEdgeZone,
    _ => throw ArgumentError('Unknown ExtendedLocationTypes value: $value'),
  };
}
