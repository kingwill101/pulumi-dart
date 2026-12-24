// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_discoveryengine_v1alpha_get_conversation_args_doc}
/// Arguments for getConversation.
/// {@endtemplate}
/// {@macro pulumi_discoveryengine_v1alpha_get_conversation_args_doc}
class const GetConversationArgs({
  required final pulumi.Input<String> collectionId,
  required final pulumi.Input<String> conversationId,
  required final pulumi.Input<String> dataStoreId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionId': collectionId,
      'conversationId': conversationId,
      'dataStoreId': dataStoreId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionId: pulumi.decodeInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      conversationId: pulumi.decodeInput(
        map['conversationId'],
        pulumi.decodeString,
      ),
      dataStoreId: pulumi.decodeInput(map['dataStoreId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
