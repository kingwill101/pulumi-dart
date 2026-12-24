import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of pipeline
enum PipelineType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  logs("Logs");

  static PipelineType fromValue(String value) => switch (value) {
    "Logs" => .logs,
    _ => throw ArgumentError('Unknown PipelineType value: $value'),
  };
}
