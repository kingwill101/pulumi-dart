// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getHostingChannel.
class const GetHostingChannelResult({
  final String? channelId,
  final String? deletionPolicy,
  final Map<String, String>? effectiveLabels,
  final String? expireTime,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,

  /// The fully-qualified resource name for the channel, in the format: `sites/{{site_id}}/channels/{{channel_id}}`.
  final String? name,
  final Map<String, String>? pulumiLabels,
  final int? retainedReleaseCount,
  final String? siteId,
  final String? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelId': ?channelId,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'expireTime': ?expireTime,
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'pulumiLabels': ?pulumiLabels,
      'retainedReleaseCount': ?retainedReleaseCount,
      'siteId': ?siteId,
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelId: pulumi.decodeOptional(map['channelId'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      retainedReleaseCount: pulumi.decodeOptional(
        map['retainedReleaseCount'],
        pulumi.decodeInt,
      ),
      siteId: pulumi.decodeOptional(map['siteId'], pulumi.decodeString),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeString),
    );
  }
}
