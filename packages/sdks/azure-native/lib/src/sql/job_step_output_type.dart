import 'package:pulumi/pulumi.dart' as pulumi;

/// The output destination type.
enum JobStepOutputType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSqlDatabase("SqlDatabase");

  static JobStepOutputType fromValue(String value) => switch (value) {
    "SqlDatabase" => .valueSqlDatabase,
    _ => throw ArgumentError('Unknown JobStepOutputType value: $value'),
  };
}
