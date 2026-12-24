import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of the DataSource.
enum DataSourceKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWindowsEvent("WindowsEvent"),
  valueWindowsPerformanceCounter("WindowsPerformanceCounter"),
  valueIISLogs("IISLogs"),
  valueLinuxSyslog("LinuxSyslog"),
  valueLinuxSyslogCollection("LinuxSyslogCollection"),
  valueLinuxPerformanceObject("LinuxPerformanceObject"),
  valueLinuxPerformanceCollection("LinuxPerformanceCollection"),
  valueCustomLog("CustomLog"),
  valueCustomLogCollection("CustomLogCollection"),
  valueAzureAuditLog("AzureAuditLog"),
  valueAzureActivityLog("AzureActivityLog"),
  valueGenericDataSource("GenericDataSource"),
  valueChangeTrackingCustomPath("ChangeTrackingCustomPath"),
  valueChangeTrackingPath("ChangeTrackingPath"),
  valueChangeTrackingServices("ChangeTrackingServices"),
  valueChangeTrackingDataTypeConfiguration(
    "ChangeTrackingDataTypeConfiguration",
  ),
  valueChangeTrackingDefaultRegistry("ChangeTrackingDefaultRegistry"),
  valueChangeTrackingRegistry("ChangeTrackingRegistry"),
  valueChangeTrackingLinuxPath("ChangeTrackingLinuxPath"),
  valueLinuxChangeTrackingPath("LinuxChangeTrackingPath"),
  valueChangeTrackingContentLocation("ChangeTrackingContentLocation"),
  valueWindowsTelemetry("WindowsTelemetry"),
  valueOffice365("Office365"),
  valueSecurityWindowsBaselineConfiguration(
    "SecurityWindowsBaselineConfiguration",
  ),
  valueSecurityCenterSecurityWindowsBaselineConfiguration(
    "SecurityCenterSecurityWindowsBaselineConfiguration",
  ),
  valueSecurityEventCollectionConfiguration(
    "SecurityEventCollectionConfiguration",
  ),
  valueSecurityInsightsSecurityEventCollectionConfiguration(
    "SecurityInsightsSecurityEventCollectionConfiguration",
  ),
  valueImportComputerGroup("ImportComputerGroup"),
  valueNetworkMonitoring("NetworkMonitoring"),
  valueItsm("Itsm"),
  valueDnsAnalytics("DnsAnalytics"),
  valueApplicationInsights("ApplicationInsights"),
  valueSqlDataClassification("SqlDataClassification");

  static DataSourceKind fromValue(String value) => switch (value) {
    "WindowsEvent" => .valueWindowsEvent,
    "WindowsPerformanceCounter" => .valueWindowsPerformanceCounter,
    "IISLogs" => .valueIISLogs,
    "LinuxSyslog" => .valueLinuxSyslog,
    "LinuxSyslogCollection" => .valueLinuxSyslogCollection,
    "LinuxPerformanceObject" => .valueLinuxPerformanceObject,
    "LinuxPerformanceCollection" => .valueLinuxPerformanceCollection,
    "CustomLog" => .valueCustomLog,
    "CustomLogCollection" => .valueCustomLogCollection,
    "AzureAuditLog" => .valueAzureAuditLog,
    "AzureActivityLog" => .valueAzureActivityLog,
    "GenericDataSource" => .valueGenericDataSource,
    "ChangeTrackingCustomPath" => .valueChangeTrackingCustomPath,
    "ChangeTrackingPath" => .valueChangeTrackingPath,
    "ChangeTrackingServices" => .valueChangeTrackingServices,
    "ChangeTrackingDataTypeConfiguration" =>
      .valueChangeTrackingDataTypeConfiguration,
    "ChangeTrackingDefaultRegistry" => .valueChangeTrackingDefaultRegistry,
    "ChangeTrackingRegistry" => .valueChangeTrackingRegistry,
    "ChangeTrackingLinuxPath" => .valueChangeTrackingLinuxPath,
    "LinuxChangeTrackingPath" => .valueLinuxChangeTrackingPath,
    "ChangeTrackingContentLocation" => .valueChangeTrackingContentLocation,
    "WindowsTelemetry" => .valueWindowsTelemetry,
    "Office365" => .valueOffice365,
    "SecurityWindowsBaselineConfiguration" =>
      .valueSecurityWindowsBaselineConfiguration,
    "SecurityCenterSecurityWindowsBaselineConfiguration" =>
      .valueSecurityCenterSecurityWindowsBaselineConfiguration,
    "SecurityEventCollectionConfiguration" =>
      .valueSecurityEventCollectionConfiguration,
    "SecurityInsightsSecurityEventCollectionConfiguration" =>
      .valueSecurityInsightsSecurityEventCollectionConfiguration,
    "ImportComputerGroup" => .valueImportComputerGroup,
    "NetworkMonitoring" => .valueNetworkMonitoring,
    "Itsm" => .valueItsm,
    "DnsAnalytics" => .valueDnsAnalytics,
    "ApplicationInsights" => .valueApplicationInsights,
    "SqlDataClassification" => .valueSqlDataClassification,
    _ => throw ArgumentError('Unknown DataSourceKind value: $value'),
  };
}
