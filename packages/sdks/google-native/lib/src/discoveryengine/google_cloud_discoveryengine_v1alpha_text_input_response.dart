// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1alpha_conversation_context_response.dart';

/// Defines text input.
class const GoogleCloudDiscoveryengineV1alphaTextInputResponse({
  /// Conversation context of the input.
  required final pulumi.Input<
    GoogleCloudDiscoveryengineV1alphaConversationContextResponse
  >
  context,

  /// Text input.
  required final pulumi.Input<String> input,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context':
          pulumi.Input.mapInputValue<
            GoogleCloudDiscoveryengineV1alphaConversationContextResponse,
            Map<String, dynamic>
          >(context, (value) => value.toMap()),
      'input': input,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeObjectInput(
        map['context'],
        GoogleCloudDiscoveryengineV1alphaConversationContextResponse.fromMap,
      ),
      input: pulumi.decodeInput(map['input'], pulumi.decodeString),
    );
  }
}
