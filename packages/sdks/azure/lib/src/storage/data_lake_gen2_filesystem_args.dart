// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_lake_gen2_filesystem_ace.dart';

/// {@template pulumi_storage_data_lake_gen2_filesystem_data_lake_gen2_filesystem_args_doc}
/// The set of arguments for DataLakeGen2Filesystem.
/// {@endtemplate}
/// {@macro pulumi_storage_data_lake_gen2_filesystem_data_lake_gen2_filesystem_args_doc}
class const DataLakeGen2FilesystemArgs({
  /// One or more `ace` blocks as defined below to specify the entries for the ACL for the path.
  final pulumi.Input<List<DataLakeGen2FilesystemAce>?>? aces,

  /// The default encryption scope to use for this filesystem. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? defaultEncryptionScope,

  /// Specifies the Object ID of the Azure Active Directory Group to make the owning group of the root path (i.e. `/`). Possible values also include `$superuser`.
  ///
  /// &gt; **Note:** The Storage Account requires `accountKind` to be either `StorageV2` or `BlobStorage`. In addition, `isHnsEnabled` has to be set to `true`.
  final pulumi.Input<String?>? group,

  /// The name of the Data Lake Gen2 File System which should be created within the Storage Account. Must be unique within the storage account the queue is located. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the Object ID of the Azure Active Directory User to make the owning user of the root path (i.e. `/`). Possible values also include `$superuser`.
  final pulumi.Input<String?>? owner,

  /// A mapping of Key to Base64-Encoded Values which should be assigned to this Data Lake Gen2 File System.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Specifies the ID of the Storage Account in which the Data Lake Gen2 File System should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aces':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataLakeGen2FilesystemAce>,
            List<Map<String, dynamic>>
          >(
            aces,
            (value) =>
                pulumi.Input.encodeList<
                  DataLakeGen2FilesystemAce,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultEncryptionScope': ?defaultEncryptionScope,
      'group': ?group,
      'name': ?name,
      'owner': ?owner,
      'properties': ?properties,
      'storageAccountId': storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aces: pulumi.decodeOptionalInput(
        map['aces'],
        (value) =>
            pulumi.decodeObjectList(value, DataLakeGen2FilesystemAce.fromMap),
      ),
      defaultEncryptionScope: pulumi.decodeOptionalInput(
        map['defaultEncryptionScope'],
        pulumi.decodeString,
      ),
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
