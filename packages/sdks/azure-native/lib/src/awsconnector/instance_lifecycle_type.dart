import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum InstanceLifecycleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  capacityBlock("capacity-block"),
  scheduled("scheduled"),
  spot("spot");

  static InstanceLifecycleType fromValue(String value) => switch (value) {
    "capacity-block" => .capacityBlock,
    "scheduled" => .scheduled,
    "spot" => .spot,
    _ => throw ArgumentError('Unknown InstanceLifecycleType value: $value'),
  };
}
