import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The experience level associated with the job, such as "Entry Level".
enum JobJobLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  jobLevelUnspecified("JOB_LEVEL_UNSPECIFIED"),
  entryLevel("ENTRY_LEVEL"),
  experienced("EXPERIENCED"),
  manager("MANAGER"),
  director("DIRECTOR"),
  executive("EXECUTIVE");

  static JobJobLevel fromValue(String value) => switch (value) {
    "JOB_LEVEL_UNSPECIFIED" => .jobLevelUnspecified,
    "ENTRY_LEVEL" => .entryLevel,
    "EXPERIENCED" => .experienced,
    "MANAGER" => .manager,
    "DIRECTOR" => .director,
    "EXECUTIVE" => .executive,
    _ => throw ArgumentError('Unknown JobJobLevel value: $value'),
  };
}
