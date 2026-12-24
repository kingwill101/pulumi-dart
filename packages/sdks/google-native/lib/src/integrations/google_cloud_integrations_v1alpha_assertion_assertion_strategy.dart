import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of assertion to perform.
enum GoogleCloudIntegrationsV1alphaAssertionAssertionStrategy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  assertionStrategyUnspecified("ASSERTION_STRATEGY_UNSPECIFIED"),
  assertSuccessfulExecution("ASSERT_SUCCESSFUL_EXECUTION"),
  assertFailedExecution("ASSERT_FAILED_EXECUTION"),
  assertNoExecution("ASSERT_NO_EXECUTION"),
  assertEquals("ASSERT_EQUALS"),
  assertNotEquals("ASSERT_NOT_EQUALS"),
  assertContains("ASSERT_CONTAINS"),
  assertCondition("ASSERT_CONDITION");

  static GoogleCloudIntegrationsV1alphaAssertionAssertionStrategy fromValue(
    String value,
  ) => switch (value) {
    "ASSERTION_STRATEGY_UNSPECIFIED" => .assertionStrategyUnspecified,
    "ASSERT_SUCCESSFUL_EXECUTION" => .assertSuccessfulExecution,
    "ASSERT_FAILED_EXECUTION" => .assertFailedExecution,
    "ASSERT_NO_EXECUTION" => .assertNoExecution,
    "ASSERT_EQUALS" => .assertEquals,
    "ASSERT_NOT_EQUALS" => .assertNotEquals,
    "ASSERT_CONTAINS" => .assertContains,
    "ASSERT_CONDITION" => .assertCondition,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaAssertionAssertionStrategy value: $value',
    ),
  };
}
