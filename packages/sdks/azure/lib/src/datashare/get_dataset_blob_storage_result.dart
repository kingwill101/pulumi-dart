// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dataset_blob_storage_storage_account.dart';

/// Result data returned by getDatasetBlobStorage.
class const GetDatasetBlobStorageResult({
  /// The name of the storage account container to be shared with the receiver.
  final String? containerName,
  final String? dataShareId,

  /// The name of the Data Share Dataset.
  final String? displayName,

  /// The path of the file in the storage container to be shared with the receiver.
  final String? filePath,

  /// The folder path of the file in the storage container to be shared with the receiver.
  final String? folderPath,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The name of the storage account to be shared with the receiver.
  final String? name,

  /// A `storageAccount` block as defined below.
  final List<GetDatasetBlobStorageStorageAccount>? storageAccounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': ?containerName,
      'dataShareId': ?dataShareId,
      'displayName': ?displayName,
      'filePath': ?filePath,
      'folderPath': ?folderPath,
      'id': ?id,
      'name': ?name,
      'storageAccounts': ?switch (storageAccounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatasetBlobStorageStorageAccount,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeOptional(
        map['containerName'],
        pulumi.decodeString,
      ),
      dataShareId: pulumi.decodeOptional(
        map['dataShareId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      filePath: pulumi.decodeOptional(map['filePath'], pulumi.decodeString),
      folderPath: pulumi.decodeOptional(map['folderPath'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      storageAccounts: pulumi.decodeOptional(
        map['storageAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatasetBlobStorageStorageAccount.fromMap,
        ),
      ),
    );
  }
}
