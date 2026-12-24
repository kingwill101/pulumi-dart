// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The call participant speaking for a given utterance.
class const GoogleCloudContactcenterinsightsV1ConversationParticipantResponse({
  /// Deprecated. Use `dialogflow_participant_name` instead. The name of the Dialogflow participant. Format: projects/{project}/locations/{location}/conversations/{conversation}/participants/{participant}
  required final pulumi.Input<String> dialogflowParticipant,

  /// The name of the participant provided by Dialogflow. Format: projects/{project}/locations/{location}/conversations/{conversation}/participants/{participant}
  required final pulumi.Input<String> dialogflowParticipantName,

  /// Obfuscated user ID from Dialogflow.
  required final pulumi.Input<String> obfuscatedExternalUserId,

  /// The role of the participant.
  required final pulumi.Input<String> role,

  /// A user-specified ID representing the participant.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dialogflowParticipant': dialogflowParticipant,
      'dialogflowParticipantName': dialogflowParticipantName,
      'obfuscatedExternalUserId': obfuscatedExternalUserId,
      'role': role,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dialogflowParticipant: pulumi.decodeInput(
        map['dialogflowParticipant'],
        pulumi.decodeString,
      ),
      dialogflowParticipantName: pulumi.decodeInput(
        map['dialogflowParticipantName'],
        pulumi.decodeString,
      ),
      obfuscatedExternalUserId: pulumi.decodeInput(
        map['obfuscatedExternalUserId'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
