import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the type of signal to monitor.
enum MonitorComputeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  serverlessSpark("ServerlessSpark");

  static MonitorComputeType fromValue(String value) => switch (value) {
    "ServerlessSpark" => .serverlessSpark,
    _ => throw ArgumentError('Unknown MonitorComputeType value: $value'),
  };
}
