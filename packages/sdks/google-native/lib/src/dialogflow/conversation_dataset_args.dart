// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dialogflow_v2_conversation_dataset_args_doc}
/// The set of arguments for ConversationDataset.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v2_conversation_dataset_args_doc}
class const ConversationDatasetArgs({
  /// Optional. The description of the dataset. Maximum of 10000 bytes.
  final pulumi.Input<String?>? description,

  /// The display name of the dataset. Maximum of 64 bytes.
  required final pulumi.Input<String> displayName,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
