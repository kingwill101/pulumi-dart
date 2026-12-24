// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_essentialcontacts_document_ai_warehouse_location_document_ai_warehouse_location_args_doc}
/// The set of arguments for DocumentAiWarehouseLocation.
/// {@endtemplate}
/// {@macro pulumi_essentialcontacts_document_ai_warehouse_location_document_ai_warehouse_location_args_doc}
class const DocumentAiWarehouseLocationArgs({
  /// The access control mode for accessing the customer data.
  /// Possible values are: `ACL_MODE_DOCUMENT_LEVEL_ACCESS_CONTROL_GCI`, `ACL_MODE_DOCUMENT_LEVEL_ACCESS_CONTROL_BYOID`, `ACL_MODE_UNIVERSAL_ACCESS`.
  required final pulumi.Input<String> accessControlMode,

  /// The type of database used to store customer data.
  /// Possible values are: `DB_INFRA_SPANNER`, `DB_CLOUD_SQL_POSTGRES`.
  required final pulumi.Input<String> databaseType,

  /// The default role for the person who create a document.
  /// Possible values are: `DOCUMENT_ADMIN`, `DOCUMENT_EDITOR`, `DOCUMENT_VIEWER`.
  final pulumi.Input<String?>? documentCreatorDefaultRole,

  /// The KMS key used for CMEK encryption. It is required that
  /// the kms key is in the same region as the endpoint. The
  /// same key will be used for all provisioned resources, if
  /// encryption is available. If the kmsKey is left empty, no
  /// encryption will be enforced.
  final pulumi.Input<String?>? kmsKey,

  /// The location in which the instance is to be provisioned. It takes the form projects/{projectNumber}/locations/{location}.
  required final pulumi.Input<String> location,

  /// The unique identifier of the project.
  required final pulumi.Input<String> projectNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessControlMode': accessControlMode,
      'databaseType': databaseType,
      'documentCreatorDefaultRole': ?documentCreatorDefaultRole,
      'kmsKey': ?kmsKey,
      'location': location,
      'projectNumber': projectNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessControlMode: pulumi.decodeInput(
        map['accessControlMode'],
        pulumi.decodeString,
      ),
      databaseType: pulumi.decodeInput(
        map['databaseType'],
        pulumi.decodeString,
      ),
      documentCreatorDefaultRole: pulumi.decodeOptionalInput(
        map['documentCreatorDefaultRole'],
        pulumi.decodeString,
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      projectNumber: pulumi.decodeInput(
        map['projectNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
