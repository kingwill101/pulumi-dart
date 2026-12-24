import 'package:pulumi/pulumi.dart' as pulumi;

enum AccessKeyPermissions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRead("Read"),
  valueWrite("Write"),
  valueListen("Listen"),
  valueSend("Send"),
  valueManage("Manage");

  static AccessKeyPermissions fromValue(String value) => switch (value) {
    "Read" => .valueRead,
    "Write" => .valueWrite,
    "Listen" => .valueListen,
    "Send" => .valueSend,
    "Manage" => .valueManage,
    _ => throw ArgumentError('Unknown AccessKeyPermissions value: $value'),
  };
}
