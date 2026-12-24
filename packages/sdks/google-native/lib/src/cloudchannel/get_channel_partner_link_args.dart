// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudchannel_v1_get_channel_partner_link_args_doc}
/// Arguments for getChannelPartnerLink.
/// {@endtemplate}
/// {@macro pulumi_cloudchannel_v1_get_channel_partner_link_args_doc}
class const GetChannelPartnerLinkArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> channelPartnerLinkId,
  final pulumi.Input<String?>? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'channelPartnerLinkId': channelPartnerLinkId,
      'view': ?view,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      channelPartnerLinkId: pulumi.decodeInput(
        map['channelPartnerLinkId'],
        pulumi.decodeString,
      ),
      view: pulumi.decodeOptionalInput(map['view'], pulumi.decodeString),
    );
  }
}
