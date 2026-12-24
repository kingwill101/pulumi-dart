// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_integrations_v1alpha_sfdc_channel_args_doc}
/// The set of arguments for SfdcChannel.
/// {@endtemplate}
/// {@macro pulumi_integrations_v1alpha_sfdc_channel_args_doc}
class const SfdcChannelArgs({
  /// The Channel topic defined by salesforce once an channel is opened
  final pulumi.Input<String?>? channelTopic,

  /// The description for this channel
  final pulumi.Input<String?>? description,

  /// Client level unique name/alias to easily reference a channel.
  final pulumi.Input<String?>? displayName,

  /// Indicated if a channel has any active integrations referencing it. Set to false when the channel is created, and set to true if there is any integration published with the channel configured in it.
  final pulumi.Input<bool?>? isActive,

  /// Last sfdc messsage replay id for channel
  final pulumi.Input<String?>? lastReplayId,
  final pulumi.Input<String?>? location,

  /// Resource name of the SFDC channel projects/{project}/locations/{location}/sfdcInstances/{sfdc_instance}/sfdcChannels/{sfdc_channel}.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> productId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> sfdcInstanceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelTopic': ?channelTopic,
      'description': ?description,
      'displayName': ?displayName,
      'isActive': ?isActive,
      'lastReplayId': ?lastReplayId,
      'location': ?location,
      'name': ?name,
      'productId': productId,
      'project': ?project,
      'sfdcInstanceId': sfdcInstanceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelTopic: pulumi.decodeOptionalInput(
        map['channelTopic'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      isActive: pulumi.decodeOptionalInput(map['isActive'], pulumi.decodeBool),
      lastReplayId: pulumi.decodeOptionalInput(
        map['lastReplayId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sfdcInstanceId: pulumi.decodeInput(
        map['sfdcInstanceId'],
        pulumi.decodeString,
      ),
    );
  }
}
