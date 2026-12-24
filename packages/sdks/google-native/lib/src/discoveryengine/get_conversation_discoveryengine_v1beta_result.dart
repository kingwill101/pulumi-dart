// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1beta_conversation_message_response.dart';

/// Result data returned by getConversation.
class const GetConversationDiscoveryengineV1betaResult({
  /// The time the conversation finished.
  final String? endTime,

  /// Conversation messages.
  final List<GoogleCloudDiscoveryengineV1betaConversationMessageResponse>?
  messages,

  /// Immutable. Fully qualified name `project/*/locations/global/collections/{collection}/dataStore/*/conversations/*`
  final String? name,

  /// The time the conversation started.
  final String? startTime,

  /// The state of the Conversation.
  final String? state,

  /// A unique identifier for tracking users.
  final String? userPseudoId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'messages': ?switch (messages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDiscoveryengineV1betaConversationMessageResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'startTime': ?startTime,
      'state': ?state,
      'userPseudoId': ?userPseudoId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      messages: pulumi.decodeOptional(
        map['messages'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDiscoveryengineV1betaConversationMessageResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      userPseudoId: pulumi.decodeOptional(
        map['userPseudoId'],
        pulumi.decodeString,
      ),
    );
  }
}
