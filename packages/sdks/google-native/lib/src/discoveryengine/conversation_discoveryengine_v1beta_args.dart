// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conversation_state_discoveryengine_v1beta.dart';
import 'google_cloud_discoveryengine_v1beta_conversation_message.dart';

/// {@template pulumi_discoveryengine_v1beta_conversation_discoveryengine_v1beta_args_doc}
/// The set of arguments for Conversation.
/// {@endtemplate}
/// {@macro pulumi_discoveryengine_v1beta_conversation_discoveryengine_v1beta_args_doc}
class const ConversationDiscoveryengineV1betaArgs({
  required final pulumi.Input<String> collectionId,
  required final pulumi.Input<String> dataStoreId,
  final pulumi.Input<String?>? location,

  /// Conversation messages.
  final pulumi.Input<
    List<GoogleCloudDiscoveryengineV1betaConversationMessage>?
  >?
  messages,

  /// Immutable. Fully qualified name `project/*/locations/global/collections/{collection}/dataStore/*/conversations/*`
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The state of the Conversation.
  final pulumi.Input<ConversationStateDiscoveryengineV1beta?>? state,

  /// A unique identifier for tracking users.
  final pulumi.Input<String?>? userPseudoId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionId': collectionId,
      'dataStoreId': dataStoreId,
      'location': ?location,
      'messages':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDiscoveryengineV1betaConversationMessage>,
            List<Map<String, dynamic>>
          >(
            messages,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDiscoveryengineV1betaConversationMessage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'project': ?project,
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationStateDiscoveryengineV1beta,
            String
          >(state, (value) => value.wireValue),
      'userPseudoId': ?userPseudoId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionId: pulumi.decodeInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      dataStoreId: pulumi.decodeInput(map['dataStoreId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      messages: pulumi.decodeOptionalInput(
        map['messages'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDiscoveryengineV1betaConversationMessage.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        ConversationStateDiscoveryengineV1beta.fromValue,
      ),
      userPseudoId: pulumi.decodeOptionalInput(
        map['userPseudoId'],
        pulumi.decodeString,
      ),
    );
  }
}
