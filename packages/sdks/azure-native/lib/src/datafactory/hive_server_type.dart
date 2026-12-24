import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of Hive server.
enum HiveServerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hiveServer1("HiveServer1"),
  hiveServer2("HiveServer2"),
  hiveThriftServer("HiveThriftServer");

  static HiveServerType fromValue(String value) => switch (value) {
    "HiveServer1" => .hiveServer1,
    "HiveServer2" => .hiveServer2,
    "HiveThriftServer" => .hiveThriftServer,
    _ => throw ArgumentError('Unknown HiveServerType value: $value'),
  };
}
