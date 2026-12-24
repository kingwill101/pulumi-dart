import 'package:pulumi/pulumi.dart' as pulumi;

/// The allowed permission.
enum PermissionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePublisher("Publisher"),
  valueSubscriber("Subscriber");

  static PermissionType fromValue(String value) => switch (value) {
    "Publisher" => .valuePublisher,
    "Subscriber" => .valueSubscriber,
    _ => throw ArgumentError('Unknown PermissionType value: $value'),
  };
}
