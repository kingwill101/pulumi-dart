import 'package:pulumi/pulumi.dart' as pulumi;

/// See RepoType above.
enum GitFileSourceRepoType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  cloudSourceRepositories("CLOUD_SOURCE_REPOSITORIES"),
  github("GITHUB"),
  bitbucketServer("BITBUCKET_SERVER"),
  gitlab("GITLAB");

  static GitFileSourceRepoType fromValue(String value) => switch (value) {
    "UNKNOWN" => .unknown,
    "CLOUD_SOURCE_REPOSITORIES" => .cloudSourceRepositories,
    "GITHUB" => .github,
    "BITBUCKET_SERVER" => .bitbucketServer,
    "GITLAB" => .gitlab,
    _ => throw ArgumentError('Unknown GitFileSourceRepoType value: $value'),
  };
}
