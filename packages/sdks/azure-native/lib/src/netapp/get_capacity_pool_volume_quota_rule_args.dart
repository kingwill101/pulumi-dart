// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_capacity_pool_volume_quota_rule_args_doc}
/// Arguments for getCapacityPoolVolumeQuotaRule.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_capacity_pool_volume_quota_rule_args_doc}
class const GetCapacityPoolVolumeQuotaRuleArgs({
  /// The name of the NetApp account
  required final pulumi.Input<String> accountName,

  /// The name of the capacity pool
  required final pulumi.Input<String> poolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the volume
  required final pulumi.Input<String> volumeName,

  /// The name of volume quota rule
  required final pulumi.Input<String> volumeQuotaRuleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'poolName': poolName,
      'resourceGroupName': resourceGroupName,
      'volumeName': volumeName,
      'volumeQuotaRuleName': volumeQuotaRuleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      volumeName: pulumi.decodeInput(map['volumeName'], pulumi.decodeString),
      volumeQuotaRuleName: pulumi.decodeInput(
        map['volumeQuotaRuleName'],
        pulumi.decodeString,
      ),
    );
  }
}
