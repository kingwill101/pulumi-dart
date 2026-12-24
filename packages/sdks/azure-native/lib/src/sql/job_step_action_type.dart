import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of action being executed by the job step.
enum JobStepActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTSql("TSql");

  static JobStepActionType fromValue(String value) => switch (value) {
    "TSql" => .valueTSql,
    _ => throw ArgumentError('Unknown JobStepActionType value: $value'),
  };
}
