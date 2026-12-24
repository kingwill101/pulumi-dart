// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_pure_storage_policy_args_doc}
/// The set of arguments for PureStoragePolicy.
/// {@endtemplate}
/// {@macro pulumi_avs_pure_storage_policy_args_doc}
class const PureStoragePolicyArgs({
  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Definition of a Pure Storage Policy Based Management policy
  required final pulumi.Input<String> storagePolicyDefinition,

  /// Name of the storage policy.
  final pulumi.Input<String?>? storagePolicyName,

  /// Azure resource ID of the Pure Storage Pool associated with the storage policy
  required final pulumi.Input<String> storagePoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
      'storagePolicyDefinition': storagePolicyDefinition,
      'storagePolicyName': ?storagePolicyName,
      'storagePoolId': storagePoolId,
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
      storagePolicyDefinition: pulumi.decodeInput(
        map['storagePolicyDefinition'],
        pulumi.decodeString,
      ),
      storagePolicyName: pulumi.decodeOptionalInput(
        map['storagePolicyName'],
        pulumi.decodeString,
      ),
      storagePoolId: pulumi.decodeInput(
        map['storagePoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
