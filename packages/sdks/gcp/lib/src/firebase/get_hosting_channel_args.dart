// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebase_get_hosting_channel_get_hosting_channel_args_doc}
/// Arguments for getHostingChannel.
/// {@endtemplate}
/// {@macro pulumi_firebase_get_hosting_channel_get_hosting_channel_args_doc}
class const GetHostingChannelArgs({
  /// The ID of the channel. Use `channelId = "live"` for the default channel of a site.
  required final pulumi.Input<String> channelId,

  /// The ID of the site this channel belongs to.
  required final pulumi.Input<String> siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'channelId': channelId, 'siteId': siteId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelId: pulumi.decodeInput(map['channelId'], pulumi.decodeString),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
    );
  }
}
