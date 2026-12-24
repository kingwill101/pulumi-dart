import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol (HTTP, HTTPS or TCP) used to probe for endpoint health.
enum MonitorProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hTTP("HTTP"),
  hTTPS("HTTPS"),
  tCP("TCP");

  static MonitorProtocol fromValue(String value) => switch (value) {
    "HTTP" => .hTTP,
    "HTTPS" => .hTTPS,
    "TCP" => .tCP,
    _ => throw ArgumentError('Unknown MonitorProtocol value: $value'),
  };
}
