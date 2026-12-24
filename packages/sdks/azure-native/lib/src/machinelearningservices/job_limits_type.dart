import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] JobLimit type.
enum JobLimitsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  command("Command"),
  sweep("Sweep");

  static JobLimitsType fromValue(String value) => switch (value) {
    "Command" => .command,
    "Sweep" => .sweep,
    _ => throw ArgumentError('Unknown JobLimitsType value: $value'),
  };
}
