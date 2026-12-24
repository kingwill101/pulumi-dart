import 'package:pulumi/pulumi.dart' as pulumi;

/// The repository type of the source control
enum RepoType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  github("Github"),
  azureDevOps("AzureDevOps");

  static RepoType fromValue(String value) => switch (value) {
    "Github" => .github,
    "AzureDevOps" => .azureDevOps,
    _ => throw ArgumentError('Unknown RepoType value: $value'),
  };
}
