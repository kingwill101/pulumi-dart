import 'package:pulumi/pulumi.dart' as pulumi;

/// One of the publicly available Maven repositories supported by Artifact Registry.
enum MavenRepositoryPublicRepository(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  publicRepositoryUnspecified("PUBLIC_REPOSITORY_UNSPECIFIED"),
  mavenCentral("MAVEN_CENTRAL");

  static MavenRepositoryPublicRepository fromValue(String value) =>
      switch (value) {
        "PUBLIC_REPOSITORY_UNSPECIFIED" => .publicRepositoryUnspecified,
        "MAVEN_CENTRAL" => .mavenCentral,
        _ => throw ArgumentError(
          'Unknown MavenRepositoryPublicRepository value: $value',
        ),
      };
}
