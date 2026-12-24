import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The mode of the repository.
enum RepositoryMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  standardRepository("STANDARD_REPOSITORY"),
  virtualRepository("VIRTUAL_REPOSITORY"),
  remoteRepository("REMOTE_REPOSITORY");

  static RepositoryMode fromValue(String value) => switch (value) {
    "MODE_UNSPECIFIED" => .modeUnspecified,
    "STANDARD_REPOSITORY" => .standardRepository,
    "VIRTUAL_REPOSITORY" => .virtualRepository,
    "REMOTE_REPOSITORY" => .remoteRepository,
    _ => throw ArgumentError('Unknown RepositoryMode value: $value'),
  };
}
