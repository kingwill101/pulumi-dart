// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getChannel.
class const GetChannelResult({
  /// The activation token for the channel. The token must be used by the provider to register the channel for publishing.
  final String? activationToken,

  /// The creation time.
  final String? createTime,

  /// Resource name of a KMS crypto key (managed by the user) used to encrypt/decrypt their event data. It must match the pattern `projects/*/locations/*/keyRings/*/cryptoKeys/*`.
  final String? cryptoKeyName,

  /// The resource name of the channel. Must be unique within the location on the project and must be in `projects/{project}/locations/{location}/channels/{channel_id}` format.
  final String? name,

  /// The name of the event provider (e.g. Eventarc SaaS partner) associated with the channel. This provider will be granted permissions to publish events to the channel. Format: `projects/{project}/locations/{location}/providers/{provider_id}`.
  final String? provider,

  /// The name of the Pub/Sub topic created and managed by Eventarc system as a transport for the event delivery. Format: `projects/{project}/topics/{topic_id}`.
  final String? pubsubTopic,

  /// The state of a Channel.
  final String? state,

  /// Server assigned unique identifier for the channel. The value is a UUID4 string and guaranteed to remain unchanged until the resource is deleted.
  final String? uid,

  /// The last-modified time.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationToken': ?activationToken,
      'createTime': ?createTime,
      'cryptoKeyName': ?cryptoKeyName,
      'name': ?name,
      'provider': ?provider,
      'pubsubTopic': ?pubsubTopic,
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationToken: pulumi.decodeOptional(
        map['activationToken'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      cryptoKeyName: pulumi.decodeOptional(
        map['cryptoKeyName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provider: pulumi.decodeOptional(map['provider'], pulumi.decodeString),
      pubsubTopic: pulumi.decodeOptional(
        map['pubsubTopic'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
