// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_partner_link_link_state.dart';

/// {@template pulumi_cloudchannel_v1_channel_partner_link_args_doc}
/// The set of arguments for ChannelPartnerLink.
/// {@endtemplate}
/// {@macro pulumi_cloudchannel_v1_channel_partner_link_args_doc}
class const ChannelPartnerLinkArgs({
  required final pulumi.Input<String> accountId,

  /// State of the channel partner link.
  required final pulumi.Input<ChannelPartnerLinkLinkState> linkState,

  /// Cloud Identity ID of the linked reseller.
  required final pulumi.Input<String> resellerCloudIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'linkState':
          pulumi.Input.mapInputValue<ChannelPartnerLinkLinkState, String>(
            linkState,
            (value) => value.wireValue,
          ),
      'resellerCloudIdentityId': resellerCloudIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      linkState: pulumi.decodeEnumInput(
        map['linkState'],
        ChannelPartnerLinkLinkState.fromValue,
      ),
      resellerCloudIdentityId: pulumi.decodeInput(
        map['resellerCloudIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
