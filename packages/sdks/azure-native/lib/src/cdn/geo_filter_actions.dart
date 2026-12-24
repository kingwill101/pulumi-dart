import 'package:pulumi/pulumi.dart' as pulumi;

/// Action of the geo filter, i.e. allow or block access.
enum GeoFilterActions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBlock("Block"),
  valueAllow("Allow");

  static GeoFilterActions fromValue(String value) => switch (value) {
    "Block" => .valueBlock,
    "Allow" => .valueAllow,
    _ => throw ArgumentError('Unknown GeoFilterActions value: $value'),
  };
}
