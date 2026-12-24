import 'package:pulumi/pulumi.dart' as pulumi;

/// The transport protocol to use in the Thrift layer.
enum HiveThriftTransportProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  binary("Binary"),
  sASL("SASL"),
  hTTP("HTTP ");

  static HiveThriftTransportProtocol fromValue(String value) => switch (value) {
    "Binary" => .binary,
    "SASL" => .sASL,
    "HTTP " => .hTTP,
    _ => throw ArgumentError(
      'Unknown HiveThriftTransportProtocol value: $value',
    ),
  };
}
