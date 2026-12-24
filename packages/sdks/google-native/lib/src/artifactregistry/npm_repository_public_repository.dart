import 'package:pulumi/pulumi.dart' as pulumi;

/// One of the publicly available Npm repositories supported by Artifact Registry.
enum NpmRepositoryPublicRepository(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  publicRepositoryUnspecified("PUBLIC_REPOSITORY_UNSPECIFIED"),
  npmjs("NPMJS");

  static NpmRepositoryPublicRepository fromValue(String value) =>
      switch (value) {
        "PUBLIC_REPOSITORY_UNSPECIFIED" => .publicRepositoryUnspecified,
        "NPMJS" => .npmjs,
        _ => throw ArgumentError(
          'Unknown NpmRepositoryPublicRepository value: $value',
        ),
      };
}
