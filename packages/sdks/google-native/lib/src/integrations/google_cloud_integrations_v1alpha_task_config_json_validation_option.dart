import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. If set, overrides the option configured in the Task implementation class.
enum GoogleCloudIntegrationsV1alphaTaskConfigJsonValidationOption(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  jsonValidationOptionUnspecified("JSON_VALIDATION_OPTION_UNSPECIFIED"),
  skip("SKIP"),
  preExecution("PRE_EXECUTION"),
  postExecution("POST_EXECUTION"),
  prePostExecution("PRE_POST_EXECUTION");

  static GoogleCloudIntegrationsV1alphaTaskConfigJsonValidationOption fromValue(
    String value,
  ) => switch (value) {
    "JSON_VALIDATION_OPTION_UNSPECIFIED" => .jsonValidationOptionUnspecified,
    "SKIP" => .skip,
    "PRE_EXECUTION" => .preExecution,
    "POST_EXECUTION" => .postExecution,
    "PRE_POST_EXECUTION" => .prePostExecution,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaTaskConfigJsonValidationOption value: $value',
    ),
  };
}
