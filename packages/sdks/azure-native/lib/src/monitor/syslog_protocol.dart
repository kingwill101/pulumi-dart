import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol to parse syslog messages. Default rfc3164
enum SyslogProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  rfc3164("rfc3164"),
  rfc5424("rfc5424");

  static SyslogProtocol fromValue(String value) => switch (value) {
    "rfc3164" => .rfc3164,
    "rfc5424" => .rfc5424,
    _ => throw ArgumentError('Unknown SyslogProtocol value: $value'),
  };
}
