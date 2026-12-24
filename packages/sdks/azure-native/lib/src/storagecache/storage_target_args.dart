// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_nfs_target.dart';
import 'clfs_target.dart';
import 'namespace_junction.dart';
import 'nfs3_target.dart';
import 'unknown_target.dart';

/// {@template pulumi_storagecache_storage_target_args_doc}
/// The set of arguments for StorageTarget.
/// {@endtemplate}
/// {@macro pulumi_storagecache_storage_target_args_doc}
class const StorageTargetArgs({
  /// Properties when targetType is blobNfs.
  final pulumi.Input<BlobNfsTarget?>? blobNfs,

  /// Name of cache. Length of name must not be greater than 80 and chars must be from the [-0-9a-zA-Z_] char class.
  required final pulumi.Input<String> cacheName,

  /// Properties when targetType is clfs.
  final pulumi.Input<ClfsTarget?>? clfs,

  /// List of cache namespace junctions to target for namespace associations.
  final pulumi.Input<List<NamespaceJunction>?>? junctions,

  /// Properties when targetType is nfs3.
  final pulumi.Input<Nfs3Target?>? nfs3,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Storage target operational state.
  final pulumi.Input<dynamic>? state,

  /// Name of Storage Target.
  final pulumi.Input<String?>? storageTargetName,

  /// Type of the Storage Target.
  required final pulumi.Input<dynamic> targetType,

  /// Properties when targetType is unknown.
  final pulumi.Input<UnknownTarget?>? unknown,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobNfs':
          ?pulumi.Input.mapOptionalInputValue<
            BlobNfsTarget,
            Map<String, dynamic>
          >(blobNfs, (value) => value.toMap()),
      'cacheName': cacheName,
      'clfs':
          ?pulumi.Input.mapOptionalInputValue<ClfsTarget, Map<String, dynamic>>(
            clfs,
            (value) => value.toMap(),
          ),
      'junctions':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceJunction>,
            List<Map<String, dynamic>>
          >(
            junctions,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceJunction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nfs3':
          ?pulumi.Input.mapOptionalInputValue<Nfs3Target, Map<String, dynamic>>(
            nfs3,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'state': ?state,
      'storageTargetName': ?storageTargetName,
      'targetType': targetType,
      'unknown':
          ?pulumi.Input.mapOptionalInputValue<
            UnknownTarget,
            Map<String, dynamic>
          >(unknown, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobNfs: pulumi.decodeOptionalObjectInput(
        map['blobNfs'],
        BlobNfsTarget.fromMap,
      ),
      cacheName: pulumi.decodeInput(map['cacheName'], pulumi.decodeString),
      clfs: pulumi.decodeOptionalObjectInput(map['clfs'], ClfsTarget.fromMap),
      junctions: pulumi.decodeOptionalInput(
        map['junctions'],
        (value) => pulumi.decodeObjectList(value, NamespaceJunction.fromMap),
      ),
      nfs3: pulumi.decodeOptionalObjectInput(map['nfs3'], Nfs3Target.fromMap),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      storageTargetName: pulumi.decodeOptionalInput(
        map['storageTargetName'],
        pulumi.decodeString,
      ),
      targetType: pulumi.decodeInput(map['targetType'], (value) => value),
      unknown: pulumi.decodeOptionalObjectInput(
        map['unknown'],
        UnknownTarget.fromMap,
      ),
    );
  }
}
