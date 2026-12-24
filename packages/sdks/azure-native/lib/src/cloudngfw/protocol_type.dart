import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol Type
enum ProtocolType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTCP("TCP"),
  valueUDP("UDP");

  static ProtocolType fromValue(String value) => switch (value) {
    "TCP" => .valueTCP,
    "UDP" => .valueUDP,
    _ => throw ArgumentError('Unknown ProtocolType value: $value'),
  };
}
