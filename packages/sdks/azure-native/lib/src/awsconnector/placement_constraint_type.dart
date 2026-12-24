import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of constraint. Use ``distinctInstance`` to ensure that each task in a particular group is running on a different container instance. Use ``memberOf`` to restrict the selection to a group of valid candidates.
enum PlacementConstraintType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  distinctInstance("distinctInstance"),
  memberOf("memberOf");

  static PlacementConstraintType fromValue(String value) => switch (value) {
    "distinctInstance" => .distinctInstance,
    "memberOf" => .memberOf,
    _ => throw ArgumentError('Unknown PlacementConstraintType value: $value'),
  };
}
