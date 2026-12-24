// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asymmetric_encrypted_secret.dart';

/// {@template pulumi_databoxedge_storage_account_credential_args_doc}
/// The set of arguments for StorageAccountCredential.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_storage_account_credential_args_doc}
class const StorageAccountCredentialArgs({
  /// Encrypted storage key.
  final pulumi.Input<AsymmetricEncryptedSecret?>? accountKey,

  /// Type of storage accessed on the storage account.
  required final pulumi.Input<dynamic> accountType,

  /// Alias for the storage account.
  required final pulumi.Input<String> alias,

  /// Blob end point for private clouds.
  final pulumi.Input<String?>? blobDomainName,

  /// Connection string for the storage account. Use this string if username and account key are not specified.
  final pulumi.Input<String?>? connectionString,

  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// The storage account credential name.
  final pulumi.Input<String?>? name,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Signifies whether SSL needs to be enabled or not.
  required final pulumi.Input<dynamic> sslStatus,

  /// Id of the storage account.
  final pulumi.Input<String?>? storageAccountId,

  /// Username for the storage account.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey':
          ?pulumi.Input.mapOptionalInputValue<
            AsymmetricEncryptedSecret,
            Map<String, dynamic>
          >(accountKey, (value) => value.toMap()),
      'accountType': accountType,
      'alias': alias,
      'blobDomainName': ?blobDomainName,
      'connectionString': ?connectionString,
      'deviceName': deviceName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'sslStatus': sslStatus,
      'storageAccountId': ?storageAccountId,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKey: pulumi.decodeOptionalObjectInput(
        map['accountKey'],
        AsymmetricEncryptedSecret.fromMap,
      ),
      accountType: pulumi.decodeInput(map['accountType'], (value) => value),
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
      blobDomainName: pulumi.decodeOptionalInput(
        map['blobDomainName'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sslStatus: pulumi.decodeInput(map['sslStatus'], (value) => value),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
