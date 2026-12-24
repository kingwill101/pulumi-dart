// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'document_ai_warehouse_document_schema_property_definition.dart';

/// {@template pulumi_essentialcontacts_document_ai_warehouse_document_schema_document_ai_warehouse_document_schema_args_doc}
/// The set of arguments for DocumentAiWarehouseDocumentSchema.
/// {@endtemplate}
/// {@macro pulumi_essentialcontacts_document_ai_warehouse_document_schema_document_ai_warehouse_document_schema_args_doc}
class const DocumentAiWarehouseDocumentSchemaArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Name of the schema given by the user.
  required final pulumi.Input<String> displayName,

  /// Tells whether the document is a folder or a typical document.
  final pulumi.Input<bool?>? documentIsFolder,

  /// The location of the resource.
  required final pulumi.Input<String> location,

  /// The unique identifier of the project.
  required final pulumi.Input<String> projectNumber,

  /// Defines the metadata for a schema property.
  /// Structure is documented below.
  required final pulumi.Input<
    List<DocumentAiWarehouseDocumentSchemaPropertyDefinition>
  >
  propertyDefinitions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'documentIsFolder': ?documentIsFolder,
      'location': location,
      'projectNumber': projectNumber,
      'propertyDefinitions':
          pulumi.Input.mapInputValue<
            List<DocumentAiWarehouseDocumentSchemaPropertyDefinition>,
            List<Map<String, dynamic>>
          >(
            propertyDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  DocumentAiWarehouseDocumentSchemaPropertyDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      documentIsFolder: pulumi.decodeOptionalInput(
        map['documentIsFolder'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      projectNumber: pulumi.decodeInput(
        map['projectNumber'],
        pulumi.decodeString,
      ),
      propertyDefinitions: pulumi.decodeInput(
        map['propertyDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          DocumentAiWarehouseDocumentSchemaPropertyDefinition.fromMap,
        ),
      ),
    );
  }
}
