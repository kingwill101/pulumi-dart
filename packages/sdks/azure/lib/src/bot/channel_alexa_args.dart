// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bot_channel_alexa_channel_alexa_args_doc}
/// The set of arguments for ChannelAlexa.
/// {@endtemplate}
/// {@macro pulumi_bot_channel_alexa_channel_alexa_args_doc}
class const ChannelAlexaArgs({
  /// The name of the Bot Resource this channel will be associated with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> botName,

  /// The supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the resource group where the Alexa Channel should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The Alexa skill ID for the Alexa Channel.
  required final pulumi.Input<String> skillId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botName': botName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'skillId': skillId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botName: pulumi.decodeInput(map['botName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skillId: pulumi.decodeInput(map['skillId'], pulumi.decodeString),
    );
  }
}
