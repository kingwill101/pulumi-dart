import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the assignment type and execution of the configuration. Possible values are Audit, DeployAndAutoCorrect, ApplyAndAutoCorrect and ApplyAndMonitor.
enum AssignmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  audit("Audit"),
  deployAndAutoCorrect("DeployAndAutoCorrect"),
  applyAndAutoCorrect("ApplyAndAutoCorrect"),
  applyAndMonitor("ApplyAndMonitor");

  static AssignmentType fromValue(String value) => switch (value) {
    "Audit" => .audit,
    "DeployAndAutoCorrect" => .deployAndAutoCorrect,
    "ApplyAndAutoCorrect" => .applyAndAutoCorrect,
    "ApplyAndMonitor" => .applyAndMonitor,
    _ => throw ArgumentError('Unknown AssignmentType value: $value'),
  };
}
