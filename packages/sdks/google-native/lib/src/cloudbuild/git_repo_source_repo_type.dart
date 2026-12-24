import 'package:pulumi/pulumi.dart' as pulumi;

/// See RepoType below.
enum GitRepoSourceRepoType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  cloudSourceRepositories("CLOUD_SOURCE_REPOSITORIES"),
  github("GITHUB"),
  bitbucketServer("BITBUCKET_SERVER"),
  gitlab("GITLAB");

  static GitRepoSourceRepoType fromValue(String value) => switch (value) {
    "UNKNOWN" => .unknown,
    "CLOUD_SOURCE_REPOSITORIES" => .cloudSourceRepositories,
    "GITHUB" => .github,
    "BITBUCKET_SERVER" => .bitbucketServer,
    "GITLAB" => .gitlab,
    _ => throw ArgumentError('Unknown GitRepoSourceRepoType value: $value'),
  };
}
