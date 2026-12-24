import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the type of signal to monitor.
enum MonitoringInputDataType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  static("Static"),
  rolling("Rolling"),
  fixed("Fixed");

  static MonitoringInputDataType fromValue(String value) => switch (value) {
    "Static" => .static,
    "Rolling" => .rolling,
    "Fixed" => .fixed,
    _ => throw ArgumentError('Unknown MonitoringInputDataType value: $value'),
  };
}
