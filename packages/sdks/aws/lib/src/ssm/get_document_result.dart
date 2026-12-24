// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDocument.
class const GetDocumentResult({
  /// ARN of the document. If the document is an AWS managed document, this value will be set to the name of the document instead.
  final String? arn,

  /// The content for the SSM document in JSON or YAML format.
  final String? content,
  final String? documentFormat,

  /// The type of the document.
  final String? documentType,
  final String? documentVersion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'content': ?content,
      'documentFormat': ?documentFormat,
      'documentType': ?documentType,
      'documentVersion': ?documentVersion,
      'id': ?id,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      content: pulumi.decodeOptional(map['content'], pulumi.decodeString),
      documentFormat: pulumi.decodeOptional(
        map['documentFormat'],
        pulumi.decodeString,
      ),
      documentType: pulumi.decodeOptional(
        map['documentType'],
        pulumi.decodeString,
      ),
      documentVersion: pulumi.decodeOptional(
        map['documentVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
