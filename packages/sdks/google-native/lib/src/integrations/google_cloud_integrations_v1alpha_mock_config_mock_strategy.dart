import 'package:pulumi/pulumi.dart' as pulumi;

/// Mockstrategy defines how the particular task should be mocked during test execution
enum GoogleCloudIntegrationsV1alphaMockConfigMockStrategy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  mockStrategyUnspecified("MOCK_STRATEGY_UNSPECIFIED"),
  noMockStrategy("NO_MOCK_STRATEGY"),
  specificMockStrategy("SPECIFIC_MOCK_STRATEGY"),
  failureMockStrategy("FAILURE_MOCK_STRATEGY"),
  skipMockStrategy("SKIP_MOCK_STRATEGY");

  static GoogleCloudIntegrationsV1alphaMockConfigMockStrategy fromValue(
    String value,
  ) => switch (value) {
    "MOCK_STRATEGY_UNSPECIFIED" => .mockStrategyUnspecified,
    "NO_MOCK_STRATEGY" => .noMockStrategy,
    "SPECIFIC_MOCK_STRATEGY" => .specificMockStrategy,
    "FAILURE_MOCK_STRATEGY" => .failureMockStrategy,
    "SKIP_MOCK_STRATEGY" => .skipMockStrategy,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaMockConfigMockStrategy value: $value',
    ),
  };
}
