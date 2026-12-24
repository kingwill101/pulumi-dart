import 'package:pulumi/pulumi.dart' as pulumi;

/// Version policy defines the versions that the registry will accept.
enum MavenRepositoryConfigVersionPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  versionPolicyUnspecified("VERSION_POLICY_UNSPECIFIED"),
  release("RELEASE"),
  snapshot("SNAPSHOT");

  static MavenRepositoryConfigVersionPolicy fromValue(String value) =>
      switch (value) {
        "VERSION_POLICY_UNSPECIFIED" => .versionPolicyUnspecified,
        "RELEASE" => .release,
        "SNAPSHOT" => .snapshot,
        _ => throw ArgumentError(
          'Unknown MavenRepositoryConfigVersionPolicy value: $value',
        ),
      };
}
