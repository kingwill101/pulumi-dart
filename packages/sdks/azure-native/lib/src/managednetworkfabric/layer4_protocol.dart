import 'package:pulumi/pulumi.dart' as pulumi;

/// Layer4 protocol type that needs to be matched.
enum Layer4Protocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTCP("TCP"),
  valueUDP("UDP");

  static Layer4Protocol fromValue(String value) => switch (value) {
    "TCP" => .valueTCP,
    "UDP" => .valueUDP,
    _ => throw ArgumentError('Unknown Layer4Protocol value: $value'),
  };
}
