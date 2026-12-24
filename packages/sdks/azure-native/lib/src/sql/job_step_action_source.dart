import 'package:pulumi/pulumi.dart' as pulumi;

/// The source of the action to execute.
enum JobStepActionSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInline("Inline");

  static JobStepActionSource fromValue(String value) => switch (value) {
    "Inline" => .valueInline,
    _ => throw ArgumentError('Unknown JobStepActionSource value: $value'),
  };
}
