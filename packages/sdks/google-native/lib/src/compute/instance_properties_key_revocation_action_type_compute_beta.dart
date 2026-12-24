import 'package:pulumi/pulumi.dart' as pulumi;

/// KeyRevocationActionType of the instance. Supported options are "STOP" and "NONE". The default value is "NONE" if it is not specified.
enum InstancePropertiesKeyRevocationActionTypeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  keyRevocationActionTypeUnspecified("KEY_REVOCATION_ACTION_TYPE_UNSPECIFIED"),
  none("NONE"),
  stop("STOP");

  static InstancePropertiesKeyRevocationActionTypeComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "KEY_REVOCATION_ACTION_TYPE_UNSPECIFIED" =>
      .keyRevocationActionTypeUnspecified,
    "NONE" => .none,
    "STOP" => .stop,
    _ => throw ArgumentError(
      'Unknown InstancePropertiesKeyRevocationActionTypeComputeBeta value: $value',
    ),
  };
}
