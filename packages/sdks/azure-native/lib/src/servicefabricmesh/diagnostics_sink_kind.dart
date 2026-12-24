import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of DiagnosticsSink.
enum DiagnosticsSinkKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueAzureInternalMonitoringPipeline("AzureInternalMonitoringPipeline");

  static DiagnosticsSinkKind fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "AzureInternalMonitoringPipeline" => .valueAzureInternalMonitoringPipeline,
    _ => throw ArgumentError('Unknown DiagnosticsSinkKind value: $value'),
  };
}
