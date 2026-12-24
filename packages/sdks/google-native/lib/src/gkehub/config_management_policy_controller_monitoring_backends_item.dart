import 'package:pulumi/pulumi.dart' as pulumi;

enum ConfigManagementPolicyControllerMonitoringBackendsItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  monitoringBackendUnspecified("MONITORING_BACKEND_UNSPECIFIED"),
  prometheus("PROMETHEUS"),
  cloudMonitoring("CLOUD_MONITORING");

  static ConfigManagementPolicyControllerMonitoringBackendsItem fromValue(
    String value,
  ) => switch (value) {
    "MONITORING_BACKEND_UNSPECIFIED" => .monitoringBackendUnspecified,
    "PROMETHEUS" => .prometheus,
    "CLOUD_MONITORING" => .cloudMonitoring,
    _ => throw ArgumentError(
      'Unknown ConfigManagementPolicyControllerMonitoringBackendsItem value: $value',
    ),
  };
}
