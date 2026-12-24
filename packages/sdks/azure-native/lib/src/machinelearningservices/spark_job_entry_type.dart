import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Type of the job's entry point.
enum SparkJobEntryType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sparkJobPythonEntry("SparkJobPythonEntry"),
  sparkJobScalaEntry("SparkJobScalaEntry");

  static SparkJobEntryType fromValue(String value) => switch (value) {
    "SparkJobPythonEntry" => .sparkJobPythonEntry,
    "SparkJobScalaEntry" => .sparkJobScalaEntry,
    _ => throw ArgumentError('Unknown SparkJobEntryType value: $value'),
  };
}
