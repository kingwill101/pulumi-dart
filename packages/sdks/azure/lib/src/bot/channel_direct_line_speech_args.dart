// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bot_channel_direct_line_speech_channel_direct_line_speech_args_doc}
/// The set of arguments for ChannelDirectLineSpeech.
/// {@endtemplate}
/// {@macro pulumi_bot_channel_direct_line_speech_channel_direct_line_speech_args_doc}
class const ChannelDirectLineSpeechArgs({
  /// The name of the Bot Resource this channel will be associated with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> botName,

  /// The ID of the Cognitive Account this Bot Channel should be associated with. Either `cognitiveAccountId` or both `cognitiveServiceAccessKey` and `cognitiveServiceLocation` must be specified.
  ///
  /// &gt; **Note:** Once added, `cognitiveAccountId` cannot be removed, doing so forces a new resource to be created.
  final pulumi.Input<String?>? cognitiveAccountId,

  /// The access key to access the Cognitive Service. Either `cognitiveAccountId` or both `cognitiveServiceAccessKey` and `cognitiveServiceLocation` must be specified.
  final pulumi.Input<String?>? cognitiveServiceAccessKey,

  /// Specifies the supported Azure location where the Cognitive Service resource exists. Either `cognitiveAccountId` or both `cognitiveServiceAccessKey` and `cognitiveServiceLocation` must be specified.
  final pulumi.Input<String?>? cognitiveServiceLocation,

  /// The custom speech model id for the Direct Line Speech Channel.
  final pulumi.Input<String?>? customSpeechModelId,

  /// The custom voice deployment id for the Direct Line Speech Channel.
  final pulumi.Input<String?>? customVoiceDeploymentId,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the resource group where the Direct Line Speech Channel should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botName': botName,
      'cognitiveAccountId': ?cognitiveAccountId,
      'cognitiveServiceAccessKey': ?cognitiveServiceAccessKey,
      'cognitiveServiceLocation': ?cognitiveServiceLocation,
      'customSpeechModelId': ?customSpeechModelId,
      'customVoiceDeploymentId': ?customVoiceDeploymentId,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botName: pulumi.decodeInput(map['botName'], pulumi.decodeString),
      cognitiveAccountId: pulumi.decodeOptionalInput(
        map['cognitiveAccountId'],
        pulumi.decodeString,
      ),
      cognitiveServiceAccessKey: pulumi.decodeOptionalInput(
        map['cognitiveServiceAccessKey'],
        pulumi.decodeString,
      ),
      cognitiveServiceLocation: pulumi.decodeOptionalInput(
        map['cognitiveServiceLocation'],
        pulumi.decodeString,
      ),
      customSpeechModelId: pulumi.decodeOptionalInput(
        map['customSpeechModelId'],
        pulumi.decodeString,
      ),
      customVoiceDeploymentId: pulumi.decodeOptionalInput(
        map['customVoiceDeploymentId'],
        pulumi.decodeString,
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
