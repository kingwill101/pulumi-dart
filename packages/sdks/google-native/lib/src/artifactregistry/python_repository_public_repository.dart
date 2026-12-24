import 'package:pulumi/pulumi.dart' as pulumi;

/// One of the publicly available Python repositories supported by Artifact Registry.
enum PythonRepositoryPublicRepository(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  publicRepositoryUnspecified("PUBLIC_REPOSITORY_UNSPECIFIED"),
  pypi("PYPI");

  static PythonRepositoryPublicRepository fromValue(String value) =>
      switch (value) {
        "PUBLIC_REPOSITORY_UNSPECIFIED" => .publicRepositoryUnspecified,
        "PYPI" => .pypi,
        _ => throw ArgumentError(
          'Unknown PythonRepositoryPublicRepository value: $value',
        ),
      };
}
