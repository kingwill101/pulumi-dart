// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getStorageAccount.
class const GetStorageAccountResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// BlobEndpoint of Storage Account
  final String? blobEndpoint,

  /// The Container Count. Present only for Storage Accounts with DataPolicy set to Cloud.
  final int? containerCount,

  /// Data policy of the storage Account.
  final String? dataPolicy,

  /// Description for the storage Account.
  final String? description,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// The object name.
  final String? name,

  /// Storage Account Credential Id
  final String? storageAccountCredentialId,

  /// Current status of the storage account
  final String? storageAccountStatus,

  /// Metadata pertaining to creation and last modification of StorageAccount
  final SystemDataResponse? systemData,

  /// The hierarchical type of the object.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'blobEndpoint': ?blobEndpoint,
      'containerCount': ?containerCount,
      'dataPolicy': ?dataPolicy,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'storageAccountCredentialId': ?storageAccountCredentialId,
      'storageAccountStatus': ?storageAccountStatus,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      blobEndpoint: pulumi.decodeOptional(
        map['blobEndpoint'],
        pulumi.decodeString,
      ),
      containerCount: pulumi.decodeOptional(
        map['containerCount'],
        pulumi.decodeInt,
      ),
      dataPolicy: pulumi.decodeOptional(map['dataPolicy'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      storageAccountCredentialId: pulumi.decodeOptional(
        map['storageAccountCredentialId'],
        pulumi.decodeString,
      ),
      storageAccountStatus: pulumi.decodeOptional(
        map['storageAccountStatus'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
