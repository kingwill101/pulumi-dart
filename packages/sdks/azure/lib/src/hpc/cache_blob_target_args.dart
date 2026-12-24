// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hpc_cache_blob_target_cache_blob_target_args_doc}
/// The set of arguments for CacheBlobTarget.
/// {@endtemplate}
/// {@macro pulumi_hpc_cache_blob_target_cache_blob_target_args_doc}
class const CacheBlobTargetArgs({
  /// The name of the access policy applied to this target. Defaults to `default`.
  final pulumi.Input<String?>? accessPolicyName,

  /// The name HPC Cache, which the HPC Cache Blob Target will be added to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> cacheName,

  /// The name of the HPC Cache Blob Target. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The client-facing file path of the HPC Cache Blob Target.
  required final pulumi.Input<String> namespacePath,

  /// The name of the Resource Group in which to create the HPC Cache Blob Target. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The Resource Manager ID of the Storage Container used as the HPC Cache Blob Target. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This is the Resource Manager ID of the Storage Container, rather than the regular ID - and can be accessed on the `azure.storage.Container` Data Source/Resource as `resourceManagerId`.
  required final pulumi.Input<String> storageContainerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyName': ?accessPolicyName,
      'cacheName': cacheName,
      'name': ?name,
      'namespacePath': namespacePath,
      'resourceGroupName': resourceGroupName,
      'storageContainerId': storageContainerId,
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
    );
  }
}
