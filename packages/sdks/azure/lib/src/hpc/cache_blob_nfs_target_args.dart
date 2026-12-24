// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hpc_cache_blob_nfs_target_cache_blob_nfs_target_args_doc}
/// The set of arguments for CacheBlobNfsTarget.
/// {@endtemplate}
/// {@macro pulumi_hpc_cache_blob_nfs_target_cache_blob_nfs_target_args_doc}
class const CacheBlobNfsTargetArgs({
  /// The name of the access policy applied to this target. Defaults to `default`.
  final pulumi.Input<String?>? accessPolicyName,

  /// The name of the HPC Cache, which the HPC Cache Blob NFS Target will be added to. Changing this forces a new HPC Cache Blob NFS Target to be created.
  required final pulumi.Input<String> cacheName,

  /// The name which should be used for this HPC Cache Blob NFS Target. Changing this forces a new HPC Cache Blob NFS Target to be created.
  final pulumi.Input<String?>? name,

  /// The client-facing file path of the HPC Cache Blob NFS Target.
  required final pulumi.Input<String> namespacePath,

  /// The name of the Resource Group where the HPC Cache Blob NFS Target should exist. Changing this forces a new HPC Cache Blob NFS Target to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The Resource Manager ID of the Storage Container used as the HPC Cache Blob NFS Target. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This is the Resource Manager ID of the Storage Container, rather than the regular ID - and can be accessed on the `azure.storage.Container` Data Source/Resource as `resourceManagerId`.
  required final pulumi.Input<String> storageContainerId,

  /// The type of usage of the HPC Cache Blob NFS Target. Possible values are: `READ_HEAVY_INFREQ`, `READ_HEAVY_CHECK_180`, `READ_ONLY`, `READ_WRITE`, `WRITE_WORKLOAD_15`, `WRITE_AROUND`, `WRITE_WORKLOAD_CHECK_30`, `WRITE_WORKLOAD_CHECK_60` and `WRITE_WORKLOAD_CLOUDWS`.
  required final pulumi.Input<String> usageModel,

  /// The amount of time the cache waits before it checks the back-end storage for file updates. Possible values are between `1` and `31536000`.
  final pulumi.Input<int?>? verificationTimerInSeconds,

  /// The amount of time the cache waits after the last file change before it copies the changed file to back-end storage. Possible values are between `1` and `31536000`.
  final pulumi.Input<int?>? writeBackTimerInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyName': ?accessPolicyName,
      'cacheName': cacheName,
      'name': ?name,
      'namespacePath': namespacePath,
      'resourceGroupName': resourceGroupName,
      'storageContainerId': storageContainerId,
      'usageModel': usageModel,
      'verificationTimerInSeconds': ?verificationTimerInSeconds,
      'writeBackTimerInSeconds': ?writeBackTimerInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyName: pulumi.decodeOptionalInput(
        map['accessPolicyName'],
        pulumi.decodeString,
      ),
      cacheName: pulumi.decodeInput(map['cacheName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespacePath: pulumi.decodeInput(
        map['namespacePath'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageContainerId: pulumi.decodeInput(
        map['storageContainerId'],
        pulumi.decodeString,
      ),
      usageModel: pulumi.decodeInput(map['usageModel'], pulumi.decodeString),
      verificationTimerInSeconds: pulumi.decodeOptionalInput(
        map['verificationTimerInSeconds'],
        pulumi.decodeInt,
      ),
      writeBackTimerInSeconds: pulumi.decodeOptionalInput(
        map['writeBackTimerInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
