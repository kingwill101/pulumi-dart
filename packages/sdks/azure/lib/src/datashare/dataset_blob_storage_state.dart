// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_blob_storage_storage_account.dart';

/// Input properties used for looking up and filtering DatasetBlobStorage resources.
class const DatasetBlobStorageState({
  /// The name of the storage account container to be shared with the receiver. Changing this forces a new Data Share Blob Storage Dataset to be created.
  final pulumi.Input<String?>? containerName,

  /// The ID of the Data Share in which this Data Share Blob Storage Dataset should be created. Changing this forces a new Data Share Blob Storage Dataset to be created.
  final pulumi.Input<String?>? dataShareId,

  /// The name of the Data Share Dataset.
  final pulumi.Input<String?>? displayName,

  /// The path of the file in the storage container to be shared with the receiver. Changing this forces a new Data Share Blob Storage Dataset to be created.
  final pulumi.Input<String?>? filePath,

  /// The path of the folder in the storage container to be shared with the receiver. Changing this forces a new Data Share Blob Storage Dataset to be created.
  final pulumi.Input<String?>? folderPath,

  /// The name which should be used for this Data Share Blob Storage Dataset. Changing this forces a new Data Share Blob Storage Dataset to be created.
  final pulumi.Input<String?>? name,

  /// A `storageAccount` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<DatasetBlobStorageStorageAccount?>? storageAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': ?containerName,
      'dataShareId': ?dataShareId,
      'displayName': ?displayName,
      'filePath': ?filePath,
      'folderPath': ?folderPath,
      'name': ?name,
      'storageAccount':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetBlobStorageStorageAccount,
            Map<String, dynamic>
          >(storageAccount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      dataShareId: pulumi.decodeOptionalInput(
        map['dataShareId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      filePath: pulumi.decodeOptionalInput(
        map['filePath'],
        pulumi.decodeString,
      ),
      folderPath: pulumi.decodeOptionalInput(
        map['folderPath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageAccount: pulumi.decodeOptionalObjectInput(
        map['storageAccount'],
        DatasetBlobStorageStorageAccount.fromMap,
      ),
    );
  }
}
