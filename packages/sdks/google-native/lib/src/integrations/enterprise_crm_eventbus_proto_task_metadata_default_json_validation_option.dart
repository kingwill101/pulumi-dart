import 'package:pulumi/pulumi.dart' as pulumi;

/// Controls whether JSON workflow parameters are validated against provided schemas before and/or after this task's execution.
enum EnterpriseCrmEventbusProtoTaskMetadataDefaultJsonValidationOption(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecifiedJsonValidationOption("UNSPECIFIED_JSON_VALIDATION_OPTION"),
  skip("SKIP"),
  preExecution("PRE_EXECUTION"),
  postExecution("POST_EXECUTION"),
  prePostExecution("PRE_POST_EXECUTION");

  static EnterpriseCrmEventbusProtoTaskMetadataDefaultJsonValidationOption
  fromValue(String value) => switch (value) {
    "UNSPECIFIED_JSON_VALIDATION_OPTION" => .unspecifiedJsonValidationOption,
    "SKIP" => .skip,
    "PRE_EXECUTION" => .preExecution,
    "POST_EXECUTION" => .postExecution,
    "PRE_POST_EXECUTION" => .prePostExecution,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusProtoTaskMetadataDefaultJsonValidationOption value: $value',
    ),
  };
}
