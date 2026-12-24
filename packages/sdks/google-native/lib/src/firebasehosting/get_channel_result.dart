// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'release_response.dart';

/// Result data returned by getChannel.
class const GetChannelResult({
  /// The time at which the channel was created.
  final String? createTime,

  /// The time at which the channel will be automatically deleted. If null, the channel will not be automatically deleted. This field is present in the output whether it's set directly or via the `ttl` field.
  final String? expireTime,

  /// Text labels used for extra metadata and/or filtering.
  final Map<String, String>? labels,

  /// The fully-qualified resource name for the channel, in the format: sites/ SITE_ID/channels/CHANNEL_ID
  final String? name,

  /// The current release for the channel, if any.
  final ReleaseResponse? release,

  /// The number of previous releases to retain on the channel for rollback or other purposes. Must be a number between 1-100. Defaults to 10 for new channels.
  final int? retainedReleaseCount,

  /// Input only. A time-to-live for this channel. Sets `expire_time` to the provided duration past the time of the request.
  final String? ttl,

  /// The time at which the channel was last updated.
  final String? updateTime,

  /// The URL at which the content of this channel's current release can be viewed. This URL is a Firebase-provided subdomain of `web.app`. The content of this channel's current release can also be viewed at the Firebase-provided subdomain of `firebaseapp.com`. If this channel is the `live` channel for the Hosting site, then the content of this channel's current release can also be viewed at any connected custom domains.
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'expireTime': ?expireTime,
      'labels': ?labels,
      'name': ?name,
      'release': ?release?.toMap(),
      'retainedReleaseCount': ?retainedReleaseCount,
      'ttl': ?ttl,
      'updateTime': ?updateTime,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      release: pulumi.decodeNullableObject(
        map['release'],
        ReleaseResponse.fromMap,
      ),
      retainedReleaseCount: pulumi.decodeOptional(
        map['retainedReleaseCount'],
        pulumi.decodeInt,
      ),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
