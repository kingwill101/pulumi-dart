import 'package:pulumi/pulumi.dart' as pulumi;

/// Current serving status of this version. Only the versions with a SERVING status create instances and can be billed.SERVING_STATUS_UNSPECIFIED is an invalid value. Defaults to SERVING.
enum VersionServingStatusAppengineV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  servingStatusUnspecified("SERVING_STATUS_UNSPECIFIED"),
  serving("SERVING"),
  stopped("STOPPED");

  static VersionServingStatusAppengineV1beta fromValue(String value) =>
      switch (value) {
        "SERVING_STATUS_UNSPECIFIED" => .servingStatusUnspecified,
        "SERVING" => .serving,
        "STOPPED" => .stopped,
        _ => throw ArgumentError(
          'Unknown VersionServingStatusAppengineV1beta value: $value',
        ),
      };
}
