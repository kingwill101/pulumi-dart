import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of receiver.
enum ReceiverType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  syslog("Syslog"),
  ama("Ama"),
  pipelineGroup("PipelineGroup"),
  oTLP("OTLP"),
  uDP("UDP");

  static ReceiverType fromValue(String value) => switch (value) {
    "Syslog" => .syslog,
    "Ama" => .ama,
    "PipelineGroup" => .pipelineGroup,
    "OTLP" => .oTLP,
    "UDP" => .uDP,
    _ => throw ArgumentError('Unknown ReceiverType value: $value'),
  };
}
