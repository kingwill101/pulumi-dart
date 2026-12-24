// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebasehosting_v1beta1_channel_args_doc}
/// The set of arguments for Channel.
/// {@endtemplate}
/// {@macro pulumi_firebasehosting_v1beta1_channel_args_doc}
class const ChannelArgs({
  /// Required. Immutable. A unique ID within the site that identifies the channel.
  required final pulumi.Input<String> channelId,

  /// The time at which the channel will be automatically deleted. If null, the channel will not be automatically deleted. This field is present in the output whether it's set directly or via the `ttl` field.
  final pulumi.Input<String?>? expireTime,

  /// Text labels used for extra metadata and/or filtering.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The fully-qualified resource name for the channel, in the format: sites/ SITE_ID/channels/CHANNEL_ID
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The number of previous releases to retain on the channel for rollback or other purposes. Must be a number between 1-100. Defaults to 10 for new channels.
  final pulumi.Input<int?>? retainedReleaseCount,
  required final pulumi.Input<String> siteId,

  /// Input only. A time-to-live for this channel. Sets `expire_time` to the provided duration past the time of the request.
  final pulumi.Input<String?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelId': channelId,
      'expireTime': ?expireTime,
      'labels': ?labels,
      'name': ?name,
      'project': ?project,
      'retainedReleaseCount': ?retainedReleaseCount,
      'siteId': siteId,
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelId: pulumi.decodeInput(map['channelId'], pulumi.decodeString),
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      retainedReleaseCount: pulumi.decodeOptionalInput(
        map['retainedReleaseCount'],
        pulumi.decodeInt,
      ),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeString),
    );
  }
}
