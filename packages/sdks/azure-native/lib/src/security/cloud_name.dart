import 'package:pulumi/pulumi.dart' as pulumi;

/// The multi cloud resource's cloud name.
enum CloudName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azure("Azure"),
  aWS("AWS"),
  gCP("GCP"),
  github("Github"),
  azureDevOps("AzureDevOps"),
  gitLab("GitLab"),
  dockerHub("DockerHub"),
  jFrog("JFrog");

  static CloudName fromValue(String value) => switch (value) {
    "Azure" => .azure,
    "AWS" => .aWS,
    "GCP" => .gCP,
    "Github" => .github,
    "AzureDevOps" => .azureDevOps,
    "GitLab" => .gitLab,
    "DockerHub" => .dockerHub,
    "JFrog" => .jFrog,
    _ => throw ArgumentError('Unknown CloudName value: $value'),
  };
}
