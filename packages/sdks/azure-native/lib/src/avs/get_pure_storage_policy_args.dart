// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_get_pure_storage_policy_args_doc}
/// Arguments for getPureStoragePolicy.
/// {@endtemplate}
/// {@macro pulumi_avs_get_pure_storage_policy_args_doc}
class const GetPureStoragePolicyArgs({
  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the storage policy.
  required final pulumi.Input<String> storagePolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
      'storagePolicyName': storagePolicyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storagePolicyName: pulumi.decodeInput(
        map['storagePolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
