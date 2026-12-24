import 'package:pulumi/pulumi.dart' as pulumi;

enum ExecutionConfigUsagesItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  executionEnvironmentUsageUnspecified(
    "EXECUTION_ENVIRONMENT_USAGE_UNSPECIFIED",
  ),
  render("RENDER"),
  deploy("DEPLOY"),
  verify("VERIFY"),
  predeploy("PREDEPLOY"),
  postdeploy("POSTDEPLOY");

  static ExecutionConfigUsagesItem fromValue(String value) => switch (value) {
    "EXECUTION_ENVIRONMENT_USAGE_UNSPECIFIED" =>
      .executionEnvironmentUsageUnspecified,
    "RENDER" => .render,
    "DEPLOY" => .deploy,
    "VERIFY" => .verify,
    "PREDEPLOY" => .predeploy,
    "POSTDEPLOY" => .postdeploy,
    _ => throw ArgumentError('Unknown ExecutionConfigUsagesItem value: $value'),
  };
}
