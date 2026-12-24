import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration type. Eg: Deployment/Discovery
enum SAPConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  deployment("Deployment"),
  discovery("Discovery"),
  deploymentWithOSConfig("DeploymentWithOSConfig");

  static SAPConfigurationType fromValue(String value) => switch (value) {
    "Deployment" => .deployment,
    "Discovery" => .discovery,
    "DeploymentWithOSConfig" => .deploymentWithOSConfig,
    _ => throw ArgumentError('Unknown SAPConfigurationType value: $value'),
  };
}
