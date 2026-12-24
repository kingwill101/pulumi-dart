import 'package:pulumi/pulumi.dart' as pulumi;

enum AccessRights(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueListen("Listen"),
  valueManage("Manage"),
  valueSend("Send");

  static AccessRights fromValue(String value) => switch (value) {
    "Listen" => .valueListen,
    "Manage" => .valueManage,
    "Send" => .valueSend,
    _ => throw ArgumentError('Unknown AccessRights value: $value'),
  };
}
