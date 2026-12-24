// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventarc_v1_channel_connection_args_doc}
/// The set of arguments for ChannelConnection.
/// {@endtemplate}
/// {@macro pulumi_eventarc_v1_channel_connection_args_doc}
class const ChannelConnectionArgs({
  /// Input only. Activation token for the channel. The token will be used during the creation of ChannelConnection to bind the channel with the provider project. This field will not be stored in the provider resource.
  final pulumi.Input<String?>? activationToken,

  /// The name of the connected subscriber Channel. This is a weak reference to avoid cross project and cross accounts references. This must be in `projects/{project}/location/{location}/channels/{channel_id}` format.
  required final pulumi.Input<String> channel,

  /// Required. The user-provided ID to be assigned to the channel connection.
  required final pulumi.Input<String> channelConnectionId,
  final pulumi.Input<String?>? location,

  /// The name of the connection.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationToken': ?activationToken,
      'channel': channel,
      'channelConnectionId': channelConnectionId,
      'location': ?location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationToken: pulumi.decodeOptionalInput(
        map['activationToken'],
        pulumi.decodeString,
      ),
      channel: pulumi.decodeInput(map['channel'], pulumi.decodeString),
      channelConnectionId: pulumi.decodeInput(
        map['channelConnectionId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
