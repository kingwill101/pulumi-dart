// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_repricing_config.dart';

/// {@template pulumi_cloudchannel_v1_channel_partner_repricing_config_args_doc}
/// The set of arguments for ChannelPartnerRepricingConfig.
/// {@endtemplate}
/// {@macro pulumi_cloudchannel_v1_channel_partner_repricing_config_args_doc}
class const ChannelPartnerRepricingConfigArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> channelPartnerLinkId,

  /// The configuration for bill modifications made by a reseller before sending it to ChannelPartner.
  required final pulumi.Input<GoogleCloudChannelV1RepricingConfig>
  repricingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'channelPartnerLinkId': channelPartnerLinkId,
      'repricingConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudChannelV1RepricingConfig,
            Map<String, dynamic>
          >(repricingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      channelPartnerLinkId: pulumi.decodeInput(
        map['channelPartnerLinkId'],
        pulumi.decodeString,
      ),
      repricingConfig: pulumi.decodeObjectInput(
        map['repricingConfig'],
        GoogleCloudChannelV1RepricingConfig.fromMap,
      ),
    );
  }
}
