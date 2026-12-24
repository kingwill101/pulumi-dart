// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Dialogflow source of conversation data.
class const GoogleCloudContactcenterinsightsV1DialogflowSourceResponse({
  /// Cloud Storage URI that points to a file that contains the conversation audio.
  required final pulumi.Input<String> audioUri,

  /// The name of the Dialogflow conversation that this conversation resource is derived from. Format: projects/{project}/locations/{location}/conversations/{conversation}
  required final pulumi.Input<String> dialogflowConversation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioUri': audioUri,
      'dialogflowConversation': dialogflowConversation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioUri: pulumi.decodeInput(map['audioUri'], pulumi.decodeString),
      dialogflowConversation: pulumi.decodeInput(
        map['dialogflowConversation'],
        pulumi.decodeString,
      ),
    );
  }
}
