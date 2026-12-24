import 'package:pulumi/pulumi.dart' as pulumi;

/// A common public repository base for Yum.
enum GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigYumRepositoryPublicRepositoryRepositoryBase(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  repositoryBaseUnspecified("REPOSITORY_BASE_UNSPECIFIED"),
  centos("CENTOS"),
  centosDebug("CENTOS_DEBUG"),
  centosVault("CENTOS_VAULT"),
  centosStream("CENTOS_STREAM"),
  rocky("ROCKY"),
  epel("EPEL");

  static GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigYumRepositoryPublicRepositoryRepositoryBase
  fromValue(String value) => switch (value) {
    "REPOSITORY_BASE_UNSPECIFIED" => .repositoryBaseUnspecified,
    "CENTOS" => .centos,
    "CENTOS_DEBUG" => .centosDebug,
    "CENTOS_VAULT" => .centosVault,
    "CENTOS_STREAM" => .centosStream,
    "ROCKY" => .rocky,
    "EPEL" => .epel,
    _ => throw ArgumentError(
      'Unknown GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigYumRepositoryPublicRepositoryRepositoryBase value: $value',
    ),
  };
}
