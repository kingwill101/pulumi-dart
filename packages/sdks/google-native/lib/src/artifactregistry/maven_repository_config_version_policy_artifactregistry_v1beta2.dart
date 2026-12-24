import 'package:pulumi/pulumi.dart' as pulumi;

/// Version policy defines the versions that the registry will accept.
enum MavenRepositoryConfigVersionPolicyArtifactregistryV1beta2(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  versionPolicyUnspecified("VERSION_POLICY_UNSPECIFIED"),
  release("RELEASE"),
  snapshot("SNAPSHOT");

  static MavenRepositoryConfigVersionPolicyArtifactregistryV1beta2 fromValue(
    String value,
  ) => switch (value) {
    "VERSION_POLICY_UNSPECIFIED" => .versionPolicyUnspecified,
    "RELEASE" => .release,
    "SNAPSHOT" => .snapshot,
    _ => throw ArgumentError(
      'Unknown MavenRepositoryConfigVersionPolicyArtifactregistryV1beta2 value: $value',
    ),
  };
}
