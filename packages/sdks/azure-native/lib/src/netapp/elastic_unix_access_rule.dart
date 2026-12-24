import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the Unix file access level for the volume. It encompasses both read-only and read-write permissions. Additionally, NoAccess can be set to block all access to the volume
enum ElasticUnixAccessRule(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  readOnly("ReadOnly"),
  readWrite("ReadWrite"),
  noAccess("NoAccess");

  static ElasticUnixAccessRule fromValue(String value) => switch (value) {
    "ReadOnly" => .readOnly,
    "ReadWrite" => .readWrite,
    "NoAccess" => .noAccess,
    _ => throw ArgumentError('Unknown ElasticUnixAccessRule value: $value'),
  };
}
