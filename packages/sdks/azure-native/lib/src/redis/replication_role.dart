import 'package:pulumi/pulumi.dart' as pulumi;

/// Role of the linked server.
enum ReplicationRole(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePrimary("Primary"),
  valueSecondary("Secondary");

  static ReplicationRole fromValue(String value) => switch (value) {
    "Primary" => .valuePrimary,
    "Secondary" => .valueSecondary,
    _ => throw ArgumentError('Unknown ReplicationRole value: $value'),
  };
}
