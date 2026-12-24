// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_metadata_response.dart';
import 'system_data_response.dart';
import 'validation_error_response.dart';

/// Result data returned by getFileImport.
class const GetFileImportResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The content type of this file.
  final String? contentType,

  /// The time the file was imported.
  final String? createdTimeUTC,

  /// Represents the error file (if the import was ingested with errors or failed the validation).
  final FileMetadataResponse? errorFile,

  /// An ordered list of some of the errors that were encountered during validation.
  final List<ValidationErrorResponse>? errorsPreview,

  /// The time the files associated with this import are deleted from the storage account.
  final String? filesValidUntilTimeUTC,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Represents the imported file.
  final FileMetadataResponse? importFile,

  /// The time the file import record is soft deleted from the database and history.
  final String? importValidUntilTimeUTC,

  /// The number of records that have been successfully ingested.
  final int? ingestedRecordCount,

  /// Describes how to ingest the records in the file.
  final String? ingestionMode,

  /// The name of the resource
  final String? name,

  /// The source for the data in the file.
  final String? source,

  /// The state of the file import.
  final String? state,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The number of records in the file.
  final int? totalRecordCount,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The number of records that have passed validation.
  final int? validRecordCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'contentType': ?contentType,
      'createdTimeUTC': ?createdTimeUTC,
      'errorFile': ?errorFile?.toMap(),
      'errorsPreview': ?switch (errorsPreview) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ValidationErrorResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filesValidUntilTimeUTC': ?filesValidUntilTimeUTC,
      'id': ?id,
      'importFile': ?importFile?.toMap(),
      'importValidUntilTimeUTC': ?importValidUntilTimeUTC,
      'ingestedRecordCount': ?ingestedRecordCount,
      'ingestionMode': ?ingestionMode,
      'name': ?name,
      'source': ?source,
      'state': ?state,
      'systemData': ?systemData?.toMap(),
      'totalRecordCount': ?totalRecordCount,
      'type': ?type,
      'validRecordCount': ?validRecordCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptional(
        map['contentType'],
        pulumi.decodeString,
      ),
      createdTimeUTC: pulumi.decodeOptional(
        map['createdTimeUTC'],
        pulumi.decodeString,
      ),
      errorFile: pulumi.decodeNullableObject(
        map['errorFile'],
        FileMetadataResponse.fromMap,
      ),
      errorsPreview: pulumi.decodeOptional(
        map['errorsPreview'],
        (value) =>
            pulumi.decodeObjectList(value, ValidationErrorResponse.fromMap),
      ),
      filesValidUntilTimeUTC: pulumi.decodeOptional(
        map['filesValidUntilTimeUTC'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      importFile: pulumi.decodeNullableObject(
        map['importFile'],
        FileMetadataResponse.fromMap,
      ),
      importValidUntilTimeUTC: pulumi.decodeOptional(
        map['importValidUntilTimeUTC'],
        pulumi.decodeString,
      ),
      ingestedRecordCount: pulumi.decodeOptional(
        map['ingestedRecordCount'],
        pulumi.decodeInt,
      ),
      ingestionMode: pulumi.decodeOptional(
        map['ingestionMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      totalRecordCount: pulumi.decodeOptional(
        map['totalRecordCount'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      validRecordCount: pulumi.decodeOptional(
        map['validRecordCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
