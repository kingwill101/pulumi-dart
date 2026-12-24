// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_cloud_identity_info_response.dart';

/// Result data returned by getChannelPartnerLink.
class const GetChannelPartnerLinkResult({
  /// Cloud Identity info of the channel partner (IR).
  final GoogleCloudChannelV1CloudIdentityInfoResponse?
  channelPartnerCloudIdentityInfo,

  /// Timestamp of when the channel partner link is created.
  final String? createTime,

  /// URI of the web page where partner accepts the link invitation.
  final String? inviteLinkUri,

  /// State of the channel partner link.
  final String? linkState,

  /// Resource name for the channel partner link, in the format accounts/{account_id}/channelPartnerLinks/{id}.
  final String? name,

  /// Public identifier that a customer must use to generate a transfer token to move to this distributor-reseller combination.
  final String? publicId,

  /// Cloud Identity ID of the linked reseller.
  final String? resellerCloudIdentityId,

  /// Timestamp of when the channel partner link is updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelPartnerCloudIdentityInfo': ?channelPartnerCloudIdentityInfo
          ?.toMap(),
      'createTime': ?createTime,
      'inviteLinkUri': ?inviteLinkUri,
      'linkState': ?linkState,
      'name': ?name,
      'publicId': ?publicId,
      'resellerCloudIdentityId': ?resellerCloudIdentityId,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelPartnerCloudIdentityInfo: pulumi.decodeNullableObject(
        map['channelPartnerCloudIdentityInfo'],
        GoogleCloudChannelV1CloudIdentityInfoResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      inviteLinkUri: pulumi.decodeOptional(
        map['inviteLinkUri'],
        pulumi.decodeString,
      ),
      linkState: pulumi.decodeOptional(map['linkState'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicId: pulumi.decodeOptional(map['publicId'], pulumi.decodeString),
      resellerCloudIdentityId: pulumi.decodeOptional(
        map['resellerCloudIdentityId'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
