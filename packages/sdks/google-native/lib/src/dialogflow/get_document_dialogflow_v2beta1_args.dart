// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dialogflow_v2beta1_get_document_dialogflow_v2beta1_args_doc}
/// Arguments for getDocument.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v2beta1_get_document_dialogflow_v2beta1_args_doc}
class const GetDocumentDialogflowV2beta1Args({
  required final pulumi.Input<String> documentId,
  required final pulumi.Input<String> knowledgeBaseId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'documentId': documentId,
      'knowledgeBaseId': knowledgeBaseId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      documentId: pulumi.decodeInput(map['documentId'], pulumi.decodeString),
      knowledgeBaseId: pulumi.decodeInput(
        map['knowledgeBaseId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
