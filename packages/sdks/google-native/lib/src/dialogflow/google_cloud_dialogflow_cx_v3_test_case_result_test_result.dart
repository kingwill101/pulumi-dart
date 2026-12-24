import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the test case passed in the agent environment.
enum GoogleCloudDialogflowCxV3TestCaseResultTestResult(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  testResultUnspecified("TEST_RESULT_UNSPECIFIED"),
  passed("PASSED"),
  failed("FAILED");

  static GoogleCloudDialogflowCxV3TestCaseResultTestResult fromValue(
    String value,
  ) => switch (value) {
    "TEST_RESULT_UNSPECIFIED" => .testResultUnspecified,
    "PASSED" => .passed,
    "FAILED" => .failed,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowCxV3TestCaseResultTestResult value: $value',
    ),
  };
}
