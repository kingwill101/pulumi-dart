import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol either UDP or TCP.
enum Protocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTCP("TCP"),
  valueUDP("UDP");

  static Protocol fromValue(String value) => switch (value) {
    "TCP" => .valueTCP,
    "UDP" => .valueUDP,
    _ => throw ArgumentError('Unknown Protocol value: $value'),
  };
}
