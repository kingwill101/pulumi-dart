import 'package:pulumi/pulumi.dart' as pulumi;

/// Allow or deny type.
enum CustomConstraintActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  actionTypeUnspecified("ACTION_TYPE_UNSPECIFIED"),
  allow("ALLOW"),
  deny("DENY");

  static CustomConstraintActionType fromValue(String value) => switch (value) {
    "ACTION_TYPE_UNSPECIFIED" => .actionTypeUnspecified,
    "ALLOW" => .allow,
    "DENY" => .deny,
    _ => throw ArgumentError(
      'Unknown CustomConstraintActionType value: $value',
    ),
  };
}
