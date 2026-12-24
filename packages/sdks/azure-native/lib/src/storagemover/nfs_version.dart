import 'package:pulumi/pulumi.dart' as pulumi;

/// The NFS protocol version.
enum NfsVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nFSauto("NFSauto"),
  nFSv3("NFSv3"),
  nFSv4("NFSv4");

  static NfsVersion fromValue(String value) => switch (value) {
    "NFSauto" => .nFSauto,
    "NFSv3" => .nFSv3,
    "NFSv4" => .nFSv4,
    _ => throw ArgumentError('Unknown NfsVersion value: $value'),
  };
}
