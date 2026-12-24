import 'package:pulumi/pulumi.dart' as pulumi;

enum Protocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tCP("TCP"),
  uDP("UDP"),
  all("*");

  static Protocol fromValue(String value) => switch (value) {
    "TCP" => .tCP,
    "UDP" => .uDP,
    "*" => .all,
    _ => throw ArgumentError('Unknown Protocol value: $value'),
  };
}
