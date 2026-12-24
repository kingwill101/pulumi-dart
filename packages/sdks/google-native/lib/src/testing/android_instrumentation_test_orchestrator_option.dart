import 'package:pulumi/pulumi.dart' as pulumi;

/// The option of whether running each test within its own invocation of instrumentation with Android Test Orchestrator or not. ** Orchestrator is only compatible with AndroidJUnitRunner version 1.1 or higher! ** Orchestrator offers the following benefits: - No shared state - Crashes are isolated - Logs are scoped per test See for more information about Android Test Orchestrator. If not set, the test will be run without the orchestrator.
enum AndroidInstrumentationTestOrchestratorOption(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  orchestratorOptionUnspecified("ORCHESTRATOR_OPTION_UNSPECIFIED"),
  useOrchestrator("USE_ORCHESTRATOR"),
  doNotUseOrchestrator("DO_NOT_USE_ORCHESTRATOR");

  static AndroidInstrumentationTestOrchestratorOption fromValue(String value) =>
      switch (value) {
        "ORCHESTRATOR_OPTION_UNSPECIFIED" => .orchestratorOptionUnspecified,
        "USE_ORCHESTRATOR" => .useOrchestrator,
        "DO_NOT_USE_ORCHESTRATOR" => .doNotUseOrchestrator,
        _ => throw ArgumentError(
          'Unknown AndroidInstrumentationTestOrchestratorOption value: $value',
        ),
      };
}
