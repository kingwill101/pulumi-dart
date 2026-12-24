import 'package:pulumi/pulumi.dart' as pulumi;

/// Kind of the discovery rule
enum DiscoveryRuleKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  resourceGraphQuery("ResourceGraphQuery"),
  applicationInsightsTopology("ApplicationInsightsTopology");

  static DiscoveryRuleKind fromValue(String value) => switch (value) {
    "ResourceGraphQuery" => .resourceGraphQuery,
    "ApplicationInsightsTopology" => .applicationInsightsTopology,
    _ => throw ArgumentError('Unknown DiscoveryRuleKind value: $value'),
  };
}
