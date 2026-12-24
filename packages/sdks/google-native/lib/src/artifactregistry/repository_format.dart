import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The format of packages that are stored in the repository.
enum RepositoryFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  formatUnspecified("FORMAT_UNSPECIFIED"),
  docker("DOCKER"),
  maven("MAVEN"),
  npm("NPM"),
  apt("APT"),
  yum("YUM"),
  googet("GOOGET"),
  python("PYTHON"),
  kfp("KFP"),
  go("GO");

  static RepositoryFormat fromValue(String value) => switch (value) {
    "FORMAT_UNSPECIFIED" => .formatUnspecified,
    "DOCKER" => .docker,
    "MAVEN" => .maven,
    "NPM" => .npm,
    "APT" => .apt,
    "YUM" => .yum,
    "GOOGET" => .googet,
    "PYTHON" => .python,
    "KFP" => .kfp,
    "GO" => .go,
    _ => throw ArgumentError('Unknown RepositoryFormat value: $value'),
  };
}
