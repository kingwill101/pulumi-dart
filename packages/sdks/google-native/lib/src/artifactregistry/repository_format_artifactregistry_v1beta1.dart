import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The format of packages that are stored in the repository.
enum RepositoryFormatArtifactregistryV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  formatUnspecified("FORMAT_UNSPECIFIED"),
  docker("DOCKER"),
  maven("MAVEN"),
  npm("NPM"),
  apt("APT"),
  yum("YUM"),
  googet("GOOGET"),
  python("PYTHON");

  static RepositoryFormatArtifactregistryV1beta1 fromValue(String value) =>
      switch (value) {
        "FORMAT_UNSPECIFIED" => .formatUnspecified,
        "DOCKER" => .docker,
        "MAVEN" => .maven,
        "NPM" => .npm,
        "APT" => .apt,
        "YUM" => .yum,
        "GOOGET" => .googet,
        "PYTHON" => .python,
        _ => throw ArgumentError(
          'Unknown RepositoryFormatArtifactregistryV1beta1 value: $value',
        ),
      };
}
