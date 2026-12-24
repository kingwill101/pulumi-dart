import 'package:pulumi/pulumi.dart' as pulumi;

enum PolicyControllerMonitoringConfigBackendsItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  monitoringBackendUnspecified("MONITORING_BACKEND_UNSPECIFIED"),
  prometheus("PROMETHEUS"),
  cloudMonitoring("CLOUD_MONITORING");

  static PolicyControllerMonitoringConfigBackendsItem fromValue(String value) =>
      switch (value) {
        "MONITORING_BACKEND_UNSPECIFIED" => .monitoringBackendUnspecified,
        "PROMETHEUS" => .prometheus,
        "CLOUD_MONITORING" => .cloudMonitoring,
        _ => throw ArgumentError(
          'Unknown PolicyControllerMonitoringConfigBackendsItem value: $value',
        ),
      };
}
