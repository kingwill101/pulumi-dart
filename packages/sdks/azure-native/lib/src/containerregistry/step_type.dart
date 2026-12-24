import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the step.
enum StepType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDocker("Docker"),
  valueFileTask("FileTask"),
  valueEncodedTask("EncodedTask");

  static StepType fromValue(String value) => switch (value) {
    "Docker" => .valueDocker,
    "FileTask" => .valueFileTask,
    "EncodedTask" => .valueEncodedTask,
    _ => throw ArgumentError('Unknown StepType value: $value'),
  };
}
