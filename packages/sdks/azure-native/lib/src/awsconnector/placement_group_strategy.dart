import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum PlacementGroupStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cLUSTER("CLUSTER"),
  nONE("NONE"),
  pARTITION("PARTITION"),
  sPREAD("SPREAD");

  static PlacementGroupStrategy fromValue(String value) => switch (value) {
    "CLUSTER" => .cLUSTER,
    "NONE" => .nONE,
    "PARTITION" => .pARTITION,
    "SPREAD" => .sPREAD,
    _ => throw ArgumentError('Unknown PlacementGroupStrategy value: $value'),
  };
}
