// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_lake_gen2_path_ace.dart';

/// {@template pulumi_storage_data_lake_gen2_path_data_lake_gen2_path_args_doc}
/// The set of arguments for DataLakeGen2Path.
/// {@endtemplate}
/// {@macro pulumi_storage_data_lake_gen2_path_data_lake_gen2_path_args_doc}
class const DataLakeGen2PathArgs({
  /// One or more `ace` blocks as defined below to specify the entries for the ACL for the path.
  final pulumi.Input<List<DataLakeGen2PathAce>?>? aces,

  /// The name of the Data Lake Gen2 File System which should be created within the Storage Account. Must be unique within the storage account the queue is located. Changing this forces a new resource to be created.
  required final pulumi.Input<String> filesystemName,

  /// Specifies the Object ID of the Azure Active Directory Group to make the owning group. Possible values also include `$superuser`.
  final pulumi.Input<String?>? group,

  /// Specifies the Object ID of the Azure Active Directory User to make the owning user. Possible values also include `$superuser`.
  final pulumi.Input<String?>? owner,

  /// The path which should be created within the Data Lake Gen2 File System in the Storage Account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> path,

  /// Specifies the type for path to create. Currently only `directory` is supported. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resource,

  /// Specifies the ID of the Storage Account in which the Data Lake Gen2 File System should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aces':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataLakeGen2PathAce>,
            List<Map<String, dynamic>>
          >(
            aces,
            (value) =>
                pulumi.Input.encodeList<
                  DataLakeGen2PathAce,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filesystemName': filesystemName,
      'group': ?group,
      'owner': ?owner,
      'path': path,
      'resource': resource,
      'storageAccountId': storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aces: pulumi.decodeOptionalInput(
        map['aces'],
        (value) => pulumi.decodeObjectList(value, DataLakeGen2PathAce.fromMap),
      ),
      filesystemName: pulumi.decodeInput(
        map['filesystemName'],
        pulumi.decodeString,
      ),
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
