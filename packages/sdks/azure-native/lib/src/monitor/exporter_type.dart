import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of exporter.
enum ExporterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureMonitorWorkspaceLogs("AzureMonitorWorkspaceLogs"),
  pipelineGroup("PipelineGroup");

  static ExporterType fromValue(String value) => switch (value) {
    "AzureMonitorWorkspaceLogs" => .azureMonitorWorkspaceLogs,
    "PipelineGroup" => .pipelineGroup,
    _ => throw ArgumentError('Unknown ExporterType value: $value'),
  };
}
