// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudchannel_v1_get_channel_partner_repricing_config_args_doc}
/// Arguments for getChannelPartnerRepricingConfig.
/// {@endtemplate}
/// {@macro pulumi_cloudchannel_v1_get_channel_partner_repricing_config_args_doc}
class const GetChannelPartnerRepricingConfigArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> channelPartnerLinkId,
  required final pulumi.Input<String> channelPartnerRepricingConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'channelPartnerLinkId': channelPartnerLinkId,
      'channelPartnerRepricingConfigId': channelPartnerRepricingConfigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      channelPartnerLinkId: pulumi.decodeInput(
        map['channelPartnerLinkId'],
        pulumi.decodeString,
      ),
      channelPartnerRepricingConfigId: pulumi.decodeInput(
        map['channelPartnerRepricingConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
