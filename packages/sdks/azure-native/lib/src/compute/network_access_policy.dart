import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy for accessing the disk via network.
enum NetworkAccessPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allowAll("AllowAll"),
  allowPrivate("AllowPrivate"),
  denyAll("DenyAll");

  static NetworkAccessPolicy fromValue(String value) => switch (value) {
    "AllowAll" => .allowAll,
    "AllowPrivate" => .allowPrivate,
    "DenyAll" => .denyAll,
    _ => throw ArgumentError('Unknown NetworkAccessPolicy value: $value'),
  };
}
