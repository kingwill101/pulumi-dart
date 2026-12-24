import 'package:pulumi/pulumi.dart' as pulumi;

/// A common public repository base for Apt.
enum GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigAptRepositoryPublicRepositoryRepositoryBase(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  repositoryBaseUnspecified("REPOSITORY_BASE_UNSPECIFIED"),
  debian("DEBIAN"),
  ubuntu("UBUNTU"),
  debianSnapshot("DEBIAN_SNAPSHOT");

  static GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigAptRepositoryPublicRepositoryRepositoryBase
  fromValue(String value) => switch (value) {
    "REPOSITORY_BASE_UNSPECIFIED" => .repositoryBaseUnspecified,
    "DEBIAN" => .debian,
    "UBUNTU" => .ubuntu,
    "DEBIAN_SNAPSHOT" => .debianSnapshot,
    _ => throw ArgumentError(
      'Unknown GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigAptRepositoryPublicRepositoryRepositoryBase value: $value',
    ),
  };
}
