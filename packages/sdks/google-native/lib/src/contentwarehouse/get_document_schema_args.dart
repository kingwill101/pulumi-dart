// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_contentwarehouse_v1_get_document_schema_args_doc}
/// Arguments for getDocumentSchema.
/// {@endtemplate}
/// {@macro pulumi_contentwarehouse_v1_get_document_schema_args_doc}
class const GetDocumentSchemaArgs({
  required final pulumi.Input<String> documentSchemaId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'documentSchemaId': documentSchemaId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      documentSchemaId: pulumi.decodeInput(
        map['documentSchemaId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
