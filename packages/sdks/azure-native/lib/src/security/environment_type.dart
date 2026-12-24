import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the environment data.
enum EnvironmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  awsAccount("AwsAccount"),
  gcpProject("GcpProject"),
  githubScope("GithubScope"),
  azureDevOpsScope("AzureDevOpsScope"),
  gitlabScope("GitlabScope"),
  dockerHubOrganization("DockerHubOrganization"),
  jFrogArtifactory("JFrogArtifactory");

  static EnvironmentType fromValue(String value) => switch (value) {
    "AwsAccount" => .awsAccount,
    "GcpProject" => .gcpProject,
    "GithubScope" => .githubScope,
    "AzureDevOpsScope" => .azureDevOpsScope,
    "GitlabScope" => .gitlabScope,
    "DockerHubOrganization" => .dockerHubOrganization,
    "JFrogArtifactory" => .jFrogArtifactory,
    _ => throw ArgumentError('Unknown EnvironmentType value: $value'),
  };
}
