import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of auto scaling mechanism.
enum AutoScalingMechanismKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAddRemoveReplica("AddRemoveReplica");

  static AutoScalingMechanismKind fromValue(String value) => switch (value) {
    "AddRemoveReplica" => .valueAddRemoveReplica,
    _ => throw ArgumentError('Unknown AutoScalingMechanismKind value: $value'),
  };
}
