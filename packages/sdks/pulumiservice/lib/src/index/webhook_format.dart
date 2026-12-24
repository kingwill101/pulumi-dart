import 'package:pulumi/pulumi.dart' as pulumi;

enum WebhookFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRaw("raw"),
  valueSlack("slack"),
  pulumiDeployments("pulumi_deployments"),
  microsoftTeams("ms_teams");

  static WebhookFormat fromValue(String value) => switch (value) {
    "raw" => .valueRaw,
    "slack" => .valueSlack,
    "pulumi_deployments" => .pulumiDeployments,
    "ms_teams" => .microsoftTeams,
    _ => throw ArgumentError('Unknown WebhookFormat value: $value'),
  };
}
