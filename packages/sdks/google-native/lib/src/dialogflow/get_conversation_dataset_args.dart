// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dialogflow_v2_get_conversation_dataset_args_doc}
/// Arguments for getConversationDataset.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v2_get_conversation_dataset_args_doc}
class const GetConversationDatasetArgs({
  required final pulumi.Input<String> conversationDatasetId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationDatasetId': conversationDatasetId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationDatasetId: pulumi.decodeInput(
        map['conversationDatasetId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
