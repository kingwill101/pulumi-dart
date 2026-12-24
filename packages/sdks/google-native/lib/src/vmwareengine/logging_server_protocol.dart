import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Protocol used by vCenter to send logs to a logging server.
enum LoggingServerProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  protocolUnspecified("PROTOCOL_UNSPECIFIED"),
  udp("UDP"),
  tcp("TCP");

  static LoggingServerProtocol fromValue(String value) => switch (value) {
    "PROTOCOL_UNSPECIFIED" => .protocolUnspecified,
    "UDP" => .udp,
    "TCP" => .tcp,
    _ => throw ArgumentError('Unknown LoggingServerProtocol value: $value'),
  };
}
