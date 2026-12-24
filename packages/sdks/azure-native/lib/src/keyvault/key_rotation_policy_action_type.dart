import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of action.
enum KeyRotationPolicyActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRotate("rotate"),
  valueNotify("notify");

  static KeyRotationPolicyActionType fromValue(String value) => switch (value) {
    "rotate" => .valueRotate,
    "notify" => .valueNotify,
    _ => throw ArgumentError(
      'Unknown KeyRotationPolicyActionType value: $value',
    ),
  };
}
