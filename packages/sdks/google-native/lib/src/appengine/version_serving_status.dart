import 'package:pulumi/pulumi.dart' as pulumi;

/// Current serving status of this version. Only the versions with a SERVING status create instances and can be billed.SERVING_STATUS_UNSPECIFIED is an invalid value. Defaults to SERVING.
enum VersionServingStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  servingStatusUnspecified("SERVING_STATUS_UNSPECIFIED"),
  serving("SERVING"),
  stopped("STOPPED");

  static VersionServingStatus fromValue(String value) => switch (value) {
    "SERVING_STATUS_UNSPECIFIED" => .servingStatusUnspecified,
    "SERVING" => .serving,
    "STOPPED" => .stopped,
    _ => throw ArgumentError('Unknown VersionServingStatus value: $value'),
  };
}
