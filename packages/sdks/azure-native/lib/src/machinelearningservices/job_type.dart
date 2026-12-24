import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the type of job.
enum JobType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  autoML("AutoML"),
  command("Command"),
  sweep("Sweep"),
  pipeline("Pipeline"),
  spark("Spark");

  static JobType fromValue(String value) => switch (value) {
    "AutoML" => .autoML,
    "Command" => .command,
    "Sweep" => .sweep,
    "Pipeline" => .pipeline,
    "Spark" => .spark,
    _ => throw ArgumentError('Unknown JobType value: $value'),
  };
}
