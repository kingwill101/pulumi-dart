// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1beta_conversation_context.dart';

/// Defines text input.
class const GoogleCloudDiscoveryengineV1betaTextInput({
  /// Conversation context of the input.
  final pulumi.Input<GoogleCloudDiscoveryengineV1betaConversationContext?>?
  context,

  /// Text input.
  final pulumi.Input<String?>? input,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDiscoveryengineV1betaConversationContext,
            Map<String, dynamic>
          >(context, (value) => value.toMap()),
      'input': ?input,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeOptionalObjectInput(
        map['context'],
        GoogleCloudDiscoveryengineV1betaConversationContext.fromMap,
      ),
      input: pulumi.decodeOptionalInput(map['input'], pulumi.decodeString),
    );
  }
}
