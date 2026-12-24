// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_integration_account_schema_args_doc}
/// The set of arguments for IntegrationAccountSchema.
/// {@endtemplate}
/// {@macro pulumi_logic_integration_account_schema_args_doc}
class const IntegrationAccountSchemaArgs({
  /// The content.
  final pulumi.Input<String?>? content,

  /// The content type.
  final pulumi.Input<String?>? contentType,

  /// The document name.
  final pulumi.Input<String?>? documentName,

  /// The file name.
  final pulumi.Input<String?>? fileName,

  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The metadata.
  final pulumi.Input<dynamic>? metadata,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The integration account schema name.
  final pulumi.Input<String?>? schemaName,

  /// The schema type.
  required final pulumi.Input<dynamic> schemaType,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The target namespace of the schema.
  final pulumi.Input<String?>? targetNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'contentType': ?contentType,
      'documentName': ?documentName,
      'fileName': ?fileName,
      'integrationAccountName': integrationAccountName,
      'location': ?location,
      'metadata': ?metadata,
      'resourceGroupName': resourceGroupName,
      'schemaName': ?schemaName,
      'schemaType': schemaType,
      'tags': ?tags,
      'targetNamespace': ?targetNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      documentName: pulumi.decodeOptionalInput(
        map['documentName'],
        pulumi.decodeString,
      ),
      fileName: pulumi.decodeOptionalInput(
        map['fileName'],
        pulumi.decodeString,
      ),
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeOptionalInput(
        map['schemaName'],
        pulumi.decodeString,
      ),
      schemaType: pulumi.decodeInput(map['schemaType'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetNamespace: pulumi.decodeOptionalInput(
        map['targetNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
