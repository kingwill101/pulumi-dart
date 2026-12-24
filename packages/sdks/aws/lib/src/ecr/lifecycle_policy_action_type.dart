import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of action to take.
enum LifecyclePolicyActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  expire("expire"),
  transition("transition");

  static LifecyclePolicyActionType fromValue(String value) => switch (value) {
    "expire" => .expire,
    "transition" => .transition,
    _ => throw ArgumentError('Unknown LifecyclePolicyActionType value: $value'),
  };
}
