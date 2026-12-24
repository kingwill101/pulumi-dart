import 'package:pulumi/pulumi.dart' as pulumi;

/// How this Service Attachment will treat traffic sent to the tunnel_ip, destined for the consumer network.
enum ServiceAttachmentTunnelingConfigRoutingModeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  packetInjection("PACKET_INJECTION"),
  standardRouting("STANDARD_ROUTING"),
  unspecifiedRoutingMode("UNSPECIFIED_ROUTING_MODE");

  static ServiceAttachmentTunnelingConfigRoutingModeComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "PACKET_INJECTION" => .packetInjection,
    "STANDARD_ROUTING" => .standardRouting,
    "UNSPECIFIED_ROUTING_MODE" => .unspecifiedRoutingMode,
    _ => throw ArgumentError(
      'Unknown ServiceAttachmentTunnelingConfigRoutingModeComputeBeta value: $value',
    ),
  };
}
