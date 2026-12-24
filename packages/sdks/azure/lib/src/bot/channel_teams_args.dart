// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bot_channel_teams_channel_teams_args_doc}
/// The set of arguments for ChannelTeams.
/// {@endtemplate}
/// {@macro pulumi_bot_channel_teams_channel_teams_args_doc}
class const ChannelTeamsArgs({
  /// The name of the Bot Resource this channel will be associated with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> botName,

  /// Specifies whether to enable Microsoft Teams channel calls. This defaults to `false`.
  final pulumi.Input<bool?>? callingEnabled,

  /// Specifies the webhook for Microsoft Teams channel calls.
  final pulumi.Input<String?>? callingWebHook,

  /// The deployment environment for Microsoft Teams channel calls. Possible values are `CommercialDeployment` and `GCCModerateDeployment`. Defaults to `CommercialDeployment`.
  final pulumi.Input<String?>? deploymentEnvironment,
  final pulumi.Input<bool?>? enableCalling,

  /// The supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the resource group in which to create the Bot Channel. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botName': botName,
      'callingEnabled': ?callingEnabled,
      'callingWebHook': ?callingWebHook,
      'deploymentEnvironment': ?deploymentEnvironment,
      'enableCalling': ?enableCalling,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botName: pulumi.decodeInput(map['botName'], pulumi.decodeString),
      callingEnabled: pulumi.decodeOptionalInput(
        map['callingEnabled'],
        pulumi.decodeBool,
      ),
      callingWebHook: pulumi.decodeOptionalInput(
        map['callingWebHook'],
        pulumi.decodeString,
      ),
      deploymentEnvironment: pulumi.decodeOptionalInput(
        map['deploymentEnvironment'],
        pulumi.decodeString,
      ),
      enableCalling: pulumi.decodeOptionalInput(
        map['enableCalling'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
