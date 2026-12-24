import 'package:pulumi/pulumi.dart' as pulumi;

/// Overall health status. Overall status is derived based on the status of each sub level resources.
enum GoogleCloudBeyondcorpAppconnectorsV1alphaResourceInfoStatus(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  healthStatusUnspecified("HEALTH_STATUS_UNSPECIFIED"),
  healthy("HEALTHY"),
  unhealthy("UNHEALTHY"),
  unresponsive("UNRESPONSIVE"),
  degraded("DEGRADED");

  static GoogleCloudBeyondcorpAppconnectorsV1alphaResourceInfoStatus fromValue(
    String value,
  ) => switch (value) {
    "HEALTH_STATUS_UNSPECIFIED" => .healthStatusUnspecified,
    "HEALTHY" => .healthy,
    "UNHEALTHY" => .unhealthy,
    "UNRESPONSIVE" => .unresponsive,
    "DEGRADED" => .degraded,
    _ => throw ArgumentError(
      'Unknown GoogleCloudBeyondcorpAppconnectorsV1alphaResourceInfoStatus value: $value',
    ),
  };
}
