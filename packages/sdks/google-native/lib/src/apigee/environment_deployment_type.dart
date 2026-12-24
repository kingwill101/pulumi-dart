import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Deployment type supported by the environment. The deployment type can be set when creating the environment and cannot be changed. When you enable archive deployment, you will be **prevented from performing** a [subset of actions](/apigee/docs/api-platform/local-development/overview#prevented-actions) within the environment, including: * Managing the deployment of API proxy or shared flow revisions * Creating, updating, or deleting resource files * Creating, updating, or deleting target servers
enum EnvironmentDeploymentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  deploymentTypeUnspecified("DEPLOYMENT_TYPE_UNSPECIFIED"),
  proxy("PROXY"),
  archive("ARCHIVE");

  static EnvironmentDeploymentType fromValue(String value) => switch (value) {
    "DEPLOYMENT_TYPE_UNSPECIFIED" => .deploymentTypeUnspecified,
    "PROXY" => .proxy,
    "ARCHIVE" => .archive,
    _ => throw ArgumentError('Unknown EnvironmentDeploymentType value: $value'),
  };
}
