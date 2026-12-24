// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firestore_get_document_get_document_args_doc}
/// Arguments for getDocument.
/// {@endtemplate}
/// {@macro pulumi_firestore_get_document_get_document_args_doc}
class const GetDocumentArgs({
  /// The name of the collection of documents.
  required final pulumi.Input<String> collection,

  /// The name of the Firestore database.
  required final pulumi.Input<String> database,

  /// The id of the document to get.
  required final pulumi.Input<String> documentId,

  /// The project in which the database resides.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collection': collection,
      'database': database,
      'documentId': documentId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collection: pulumi.decodeInput(map['collection'], pulumi.decodeString),
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      documentId: pulumi.decodeInput(map['documentId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
