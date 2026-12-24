// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databoxedge_storage_account_args_doc}
/// The set of arguments for StorageAccount.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_storage_account_args_doc}
class const StorageAccountArgs({
  /// Data policy of the storage Account.
  required final pulumi.Input<dynamic> dataPolicy,

  /// Description for the storage Account.
  final pulumi.Input<String?>? description,

  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Storage Account Credential Id
  final pulumi.Input<String?>? storageAccountCredentialId,

  /// The StorageAccount name.
  final pulumi.Input<String?>? storageAccountName,

  /// Current status of the storage account
  final pulumi.Input<dynamic>? storageAccountStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPolicy': dataPolicy,
      'description': ?description,
      'deviceName': deviceName,
      'resourceGroupName': resourceGroupName,
      'storageAccountCredentialId': ?storageAccountCredentialId,
      'storageAccountName': ?storageAccountName,
      'storageAccountStatus': ?storageAccountStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPolicy: pulumi.decodeInput(map['dataPolicy'], (value) => value),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageAccountCredentialId: pulumi.decodeOptionalInput(
        map['storageAccountCredentialId'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageAccountStatus: pulumi.decodeOptionalInput(
        map['storageAccountStatus'],
        (value) => value,
      ),
    );
  }
}
