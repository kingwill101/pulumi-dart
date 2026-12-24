// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1alpha_conversation_context.dart';

/// Defines text input.
class const GoogleCloudDiscoveryengineV1alphaTextInput({
  /// Conversation context of the input.
  final pulumi.Input<GoogleCloudDiscoveryengineV1alphaConversationContext?>?
  context,

  /// Text input.
  final pulumi.Input<String?>? input,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDiscoveryengineV1alphaConversationContext,
            Map<String, dynamic>
          >(context, (value) => value.toMap()),
      'input': ?input,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeOptionalObjectInput(
        map['context'],
        GoogleCloudDiscoveryengineV1alphaConversationContext.fromMap,
      ),
      input: pulumi.decodeOptionalInput(map['input'], pulumi.decodeString),
    );
  }
}
