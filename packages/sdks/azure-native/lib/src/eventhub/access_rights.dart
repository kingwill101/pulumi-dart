import 'package:pulumi/pulumi.dart' as pulumi;

enum AccessRights(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueManage("Manage"),
  valueSend("Send"),
  valueListen("Listen");

  static AccessRights fromValue(String value) => switch (value) {
    "Manage" => .valueManage,
    "Send" => .valueSend,
    "Listen" => .valueListen,
    _ => throw ArgumentError('Unknown AccessRights value: $value'),
  };
}
