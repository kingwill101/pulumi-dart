// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_capacity_pool_volume_quota_rule_args_doc}
/// The set of arguments for CapacityPoolVolumeQuotaRule.
/// {@endtemplate}
/// {@macro pulumi_netapp_capacity_pool_volume_quota_rule_args_doc}
class const CapacityPoolVolumeQuotaRuleArgs({
  /// The name of the NetApp account
  required final pulumi.Input<String> accountName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the capacity pool
  required final pulumi.Input<String> poolName,

  /// Size of quota
  final pulumi.Input<double?>? quotaSizeInKiBs,

  /// UserID/GroupID/SID based on the quota target type. UserID and groupID can be found by running ‘id’ or ‘getent’ command for the user or group and SID can be found by running &lt;wmic useraccount where name='user-name' get sid&gt;
  final pulumi.Input<String?>? quotaTarget,

  /// Type of quota
  final pulumi.Input<dynamic>? quotaType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the volume
  required final pulumi.Input<String> volumeName,

  /// The name of volume quota rule
  final pulumi.Input<String?>? volumeQuotaRuleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'location': ?location,
      'poolName': poolName,
      'quotaSizeInKiBs': ?quotaSizeInKiBs,
      'quotaTarget': ?quotaTarget,
      'quotaType': ?quotaType,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'volumeName': volumeName,
      'volumeQuotaRuleName': ?volumeQuotaRuleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      quotaSizeInKiBs: pulumi.decodeOptionalInput(
        map['quotaSizeInKiBs'],
        pulumi.decodeNumber,
      ),
      quotaTarget: pulumi.decodeOptionalInput(
        map['quotaTarget'],
        pulumi.decodeString,
      ),
      quotaType: pulumi.decodeOptionalInput(map['quotaType'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      volumeName: pulumi.decodeInput(map['volumeName'], pulumi.decodeString),
      volumeQuotaRuleName: pulumi.decodeOptionalInput(
        map['volumeQuotaRuleName'],
        pulumi.decodeString,
      ),
    );
  }
}
