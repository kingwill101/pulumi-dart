import 'package:pulumi/pulumi.dart' as pulumi;

/// If set, overrides the option configured in the Task implementation class.
enum EnterpriseCrmFrontendsEventbusProtoTaskConfigJsonValidationOption(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecifiedJsonValidationOption("UNSPECIFIED_JSON_VALIDATION_OPTION"),
  skip("SKIP"),
  preExecution("PRE_EXECUTION"),
  postExecution("POST_EXECUTION"),
  prePostExecution("PRE_POST_EXECUTION");

  static EnterpriseCrmFrontendsEventbusProtoTaskConfigJsonValidationOption
  fromValue(String value) => switch (value) {
    "UNSPECIFIED_JSON_VALIDATION_OPTION" => .unspecifiedJsonValidationOption,
    "SKIP" => .skip,
    "PRE_EXECUTION" => .preExecution,
    "POST_EXECUTION" => .postExecution,
    "PRE_POST_EXECUTION" => .prePostExecution,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmFrontendsEventbusProtoTaskConfigJsonValidationOption value: $value',
    ),
  };
}
