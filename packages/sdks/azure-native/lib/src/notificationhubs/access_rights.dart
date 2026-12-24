import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines values for AccessRights.
enum AccessRights(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  manage("Manage"),
  send("Send"),
  listen("Listen");

  static AccessRights fromValue(String value) => switch (value) {
    "Manage" => .manage,
    "Send" => .send,
    "Listen" => .listen,
    _ => throw ArgumentError('Unknown AccessRights value: $value'),
  };
}
