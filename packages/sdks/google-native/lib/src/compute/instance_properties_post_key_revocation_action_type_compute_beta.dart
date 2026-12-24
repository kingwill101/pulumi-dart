import 'package:pulumi/pulumi.dart' as pulumi;

/// PostKeyRevocationActionType of the instance.
enum InstancePropertiesPostKeyRevocationActionTypeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  noop("NOOP"),
  postKeyRevocationActionTypeUnspecified(
    "POST_KEY_REVOCATION_ACTION_TYPE_UNSPECIFIED",
  ),
  shutdown("SHUTDOWN");

  static InstancePropertiesPostKeyRevocationActionTypeComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "NOOP" => .noop,
    "POST_KEY_REVOCATION_ACTION_TYPE_UNSPECIFIED" =>
      .postKeyRevocationActionTypeUnspecified,
    "SHUTDOWN" => .shutdown,
    _ => throw ArgumentError(
      'Unknown InstancePropertiesPostKeyRevocationActionTypeComputeBeta value: $value',
    ),
  };
}
