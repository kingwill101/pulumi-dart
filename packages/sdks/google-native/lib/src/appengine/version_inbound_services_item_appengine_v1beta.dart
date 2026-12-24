import 'package:pulumi/pulumi.dart' as pulumi;

enum VersionInboundServicesItemAppengineV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  inboundServiceUnspecified("INBOUND_SERVICE_UNSPECIFIED"),
  inboundServiceMail("INBOUND_SERVICE_MAIL"),
  inboundServiceMailBounce("INBOUND_SERVICE_MAIL_BOUNCE"),
  inboundServiceXmppError("INBOUND_SERVICE_XMPP_ERROR"),
  inboundServiceXmppMessage("INBOUND_SERVICE_XMPP_MESSAGE"),
  inboundServiceXmppSubscribe("INBOUND_SERVICE_XMPP_SUBSCRIBE"),
  inboundServiceXmppPresence("INBOUND_SERVICE_XMPP_PRESENCE"),
  inboundServiceChannelPresence("INBOUND_SERVICE_CHANNEL_PRESENCE"),
  inboundServiceWarmup("INBOUND_SERVICE_WARMUP");

  static VersionInboundServicesItemAppengineV1beta fromValue(String value) =>
      switch (value) {
        "INBOUND_SERVICE_UNSPECIFIED" => .inboundServiceUnspecified,
        "INBOUND_SERVICE_MAIL" => .inboundServiceMail,
        "INBOUND_SERVICE_MAIL_BOUNCE" => .inboundServiceMailBounce,
        "INBOUND_SERVICE_XMPP_ERROR" => .inboundServiceXmppError,
        "INBOUND_SERVICE_XMPP_MESSAGE" => .inboundServiceXmppMessage,
        "INBOUND_SERVICE_XMPP_SUBSCRIBE" => .inboundServiceXmppSubscribe,
        "INBOUND_SERVICE_XMPP_PRESENCE" => .inboundServiceXmppPresence,
        "INBOUND_SERVICE_CHANNEL_PRESENCE" => .inboundServiceChannelPresence,
        "INBOUND_SERVICE_WARMUP" => .inboundServiceWarmup,
        _ => throw ArgumentError(
          'Unknown VersionInboundServicesItemAppengineV1beta value: $value',
        ),
      };
}
