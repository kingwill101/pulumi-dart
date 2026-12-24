// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventarc_v1_channel_args_doc}
/// The set of arguments for Channel.
/// {@endtemplate}
/// {@macro pulumi_eventarc_v1_channel_args_doc}
class const ChannelArgs({
  /// Required. The user-provided ID to be assigned to the channel.
  required final pulumi.Input<String> channelId,

  /// Resource name of a KMS crypto key (managed by the user) used to encrypt/decrypt their event data. It must match the pattern `projects/*/locations/*/keyRings/*/cryptoKeys/*`.
  final pulumi.Input<String?>? cryptoKeyName,
  final pulumi.Input<String?>? location,

  /// The resource name of the channel. Must be unique within the location on the project and must be in `projects/{project}/locations/{location}/channels/{channel_id}` format.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The name of the event provider (e.g. Eventarc SaaS partner) associated with the channel. This provider will be granted permissions to publish events to the channel. Format: `projects/{project}/locations/{location}/providers/{provider_id}`.
  final pulumi.Input<String?>? provider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelId': channelId,
      'cryptoKeyName': ?cryptoKeyName,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'provider': ?provider,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelId: pulumi.decodeInput(map['channelId'], pulumi.decodeString),
      cryptoKeyName: pulumi.decodeOptionalInput(
        map['cryptoKeyName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      provider: pulumi.decodeOptionalInput(
        map['provider'],
        pulumi.decodeString,
      ),
    );
  }
}
