// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message storing the URIs of the ContactCenter.
class const URIsResponse({
  /// Chat Bot Uri of the ContactCenter
  required final pulumi.Input<String> chatBotUri,

  /// Media Uri of the ContactCenter.
  required final pulumi.Input<String> mediaUri,

  /// Root Uri of the ContactCenter.
  required final pulumi.Input<String> rootUri,

  /// Virtual Agent Streaming Service Uri of the ContactCenter.
  required final pulumi.Input<String> virtualAgentStreamingServiceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chatBotUri': chatBotUri,
      'mediaUri': mediaUri,
      'rootUri': rootUri,
      'virtualAgentStreamingServiceUri': virtualAgentStreamingServiceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chatBotUri: pulumi.decodeInput(map['chatBotUri'], pulumi.decodeString),
      mediaUri: pulumi.decodeInput(map['mediaUri'], pulumi.decodeString),
      rootUri: pulumi.decodeInput(map['rootUri'], pulumi.decodeString),
      virtualAgentStreamingServiceUri: pulumi.decodeInput(
        map['virtualAgentStreamingServiceUri'],
        pulumi.decodeString,
      ),
    );
  }
}
