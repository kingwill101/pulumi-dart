// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asymmetric_encrypted_secret_response.dart';
import 'system_data_response.dart';

/// Result data returned by getStorageAccountCredential.
class const GetStorageAccountCredentialResult({
  /// Encrypted storage key.
  final AsymmetricEncryptedSecretResponse? accountKey,

  /// Type of storage accessed on the storage account.
  final String? accountType,

  /// Alias for the storage account.
  final String? alias,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Blob end point for private clouds.
  final String? blobDomainName,

  /// Connection string for the storage account. Use this string if username and account key are not specified.
  final String? connectionString,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// The object name.
  final String? name,

  /// Signifies whether SSL needs to be enabled or not.
  final String? sslStatus,

  /// Id of the storage account.
  final String? storageAccountId,

  /// Metadata pertaining to creation and last modification of StorageAccountCredential
  final SystemDataResponse? systemData,

  /// The hierarchical type of the object.
  final String? type,

  /// Username for the storage account.
  final String? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': ?accountKey?.toMap(),
      'accountType': ?accountType,
      'alias': ?alias,
      'azureApiVersion': ?azureApiVersion,
      'blobDomainName': ?blobDomainName,
      'connectionString': ?connectionString,
      'id': ?id,
      'name': ?name,
      'sslStatus': ?sslStatus,
      'storageAccountId': ?storageAccountId,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKey: pulumi.decodeNullableObject(
        map['accountKey'],
        AsymmetricEncryptedSecretResponse.fromMap,
      ),
      accountType: pulumi.decodeOptional(
        map['accountType'],
        pulumi.decodeString,
      ),
      alias: pulumi.decodeOptional(map['alias'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      blobDomainName: pulumi.decodeOptional(
        map['blobDomainName'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeOptional(
        map['connectionString'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sslStatus: pulumi.decodeOptional(map['sslStatus'], pulumi.decodeString),
      storageAccountId: pulumi.decodeOptional(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
