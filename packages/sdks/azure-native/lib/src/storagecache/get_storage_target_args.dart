// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagecache_get_storage_target_args_doc}
/// Arguments for getStorageTarget.
/// {@endtemplate}
/// {@macro pulumi_storagecache_get_storage_target_args_doc}
class const GetStorageTargetArgs({
  /// Name of cache. Length of name must not be greater than 80 and chars must be from the [-0-9a-zA-Z_] char class.
  required final pulumi.Input<String> cacheName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of Storage Target.
  required final pulumi.Input<String> storageTargetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheName': cacheName,
      'resourceGroupName': resourceGroupName,
      'storageTargetName': storageTargetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheName: pulumi.decodeInput(map['cacheName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageTargetName: pulumi.decodeInput(
        map['storageTargetName'],
        pulumi.decodeString,
      ),
    );
  }
}
