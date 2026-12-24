import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. State of the channel partner link.
enum ChannelPartnerLinkLinkState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  channelPartnerLinkStateUnspecified("CHANNEL_PARTNER_LINK_STATE_UNSPECIFIED"),
  invited("INVITED"),
  active("ACTIVE"),
  revoked("REVOKED"),
  suspended("SUSPENDED");

  static ChannelPartnerLinkLinkState fromValue(String value) => switch (value) {
    "CHANNEL_PARTNER_LINK_STATE_UNSPECIFIED" =>
      .channelPartnerLinkStateUnspecified,
    "INVITED" => .invited,
    "ACTIVE" => .active,
    "REVOKED" => .revoked,
    "SUSPENDED" => .suspended,
    _ => throw ArgumentError(
      'Unknown ChannelPartnerLinkLinkState value: $value',
    ),
  };
}
