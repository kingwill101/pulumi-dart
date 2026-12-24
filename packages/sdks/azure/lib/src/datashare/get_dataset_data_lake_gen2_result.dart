// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatasetDataLakeGen2.
class const GetDatasetDataLakeGen2Result({
  /// The name of the Data Share Dataset.
  final String? displayName,

  /// The path of the file in the data lake file system to be shared with the receiver.
  final String? filePath,

  /// The name of the data lake file system to be shared with the receiver.
  final String? fileSystemName,

  /// The folder path in the data lake file system to be shared with the receiver.
  final String? folderPath,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? shareId,

  /// The resource ID of the storage account of the data lake file system to be shared with the receiver.
  final String? storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'filePath': ?filePath,
      'fileSystemName': ?fileSystemName,
      'folderPath': ?folderPath,
      'id': ?id,
      'name': ?name,
      'shareId': ?shareId,
      'storageAccountId': ?storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      filePath: pulumi.decodeOptional(map['filePath'], pulumi.decodeString),
      fileSystemName: pulumi.decodeOptional(
        map['fileSystemName'],
        pulumi.decodeString,
      ),
      folderPath: pulumi.decodeOptional(map['folderPath'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      shareId: pulumi.decodeOptional(map['shareId'], pulumi.decodeString),
      storageAccountId: pulumi.decodeOptional(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
