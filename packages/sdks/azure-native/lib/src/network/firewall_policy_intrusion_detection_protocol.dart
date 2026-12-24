import 'package:pulumi/pulumi.dart' as pulumi;

/// The rule bypass protocol.
enum FirewallPolicyIntrusionDetectionProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTCP("TCP"),
  valueUDP("UDP"),
  valueICMP("ICMP"),
  valueANY("ANY");

  static FirewallPolicyIntrusionDetectionProtocol fromValue(String value) =>
      switch (value) {
        "TCP" => .valueTCP,
        "UDP" => .valueUDP,
        "ICMP" => .valueICMP,
        "ANY" => .valueANY,
        _ => throw ArgumentError(
          'Unknown FirewallPolicyIntrusionDetectionProtocol value: $value',
        ),
      };
}
