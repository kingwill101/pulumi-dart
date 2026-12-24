import 'package:pulumi/pulumi.dart' as pulumi;

/// The strategy of the placement group determines how the instances are organized within the group.
/// See https://docs.aws.amazon.com/cli/latest/reference/ec2/create-placement-group.html
enum PlacementStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  spread("spread"),
  cluster("cluster");

  static PlacementStrategy fromValue(String value) => switch (value) {
    "spread" => .spread,
    "cluster" => .cluster,
    _ => throw ArgumentError('Unknown PlacementStrategy value: $value'),
  };
}
