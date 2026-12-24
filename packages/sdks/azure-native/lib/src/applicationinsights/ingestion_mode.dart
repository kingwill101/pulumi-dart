import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the flow of the ingestion.
enum IngestionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  applicationInsights("ApplicationInsights"),
  applicationInsightsWithDiagnosticSettings(
    "ApplicationInsightsWithDiagnosticSettings",
  ),
  logAnalytics("LogAnalytics");

  static IngestionMode fromValue(String value) => switch (value) {
    "ApplicationInsights" => .applicationInsights,
    "ApplicationInsightsWithDiagnosticSettings" =>
      .applicationInsightsWithDiagnosticSettings,
    "LogAnalytics" => .logAnalytics,
    _ => throw ArgumentError('Unknown IngestionMode value: $value'),
  };
}
