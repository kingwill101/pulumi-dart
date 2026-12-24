// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_volume_quota_rule_volume_quota_rule_args_doc}
/// The set of arguments for VolumeQuotaRule.
/// {@endtemplate}
/// {@macro pulumi_netapp_volume_quota_rule_volume_quota_rule_args_doc}
class const VolumeQuotaRuleArgs({
  /// The Azure Region where the Volume Quota Rule should exist. Changing this forces a new Volume Quota Rule to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Volume Quota Rule. Changing this forces a new Volume Quota Rule to be created.
  final pulumi.Input<String?>? name,

  /// Quota size in kibibytes.
  required final pulumi.Input<int> quotaSizeInKib,

  /// Quota Target. This can be Unix UID/GID for NFSv3/NFSv4.1 volumes and Windows User SID for CIFS based volumes. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `quotaTarget ` must be used when `quotaType` is `IndividualGroupQuota` or `IndividualUserQuota`
  ///
  /// &gt; **Note:** more information about this resource can be found at [Understand default and individual user and group quotas](https://learn.microsoft.com/en-us/azure/azure-netapp-files/default-individual-user-group-quotas-introduction)
  final pulumi.Input<String?>? quotaTarget,

  /// Quota type. Possible values are `DefaultGroupQuota`, `DefaultUserQuota`, `IndividualGroupQuota` and `IndividualUserQuota`. Please note that `IndividualGroupQuota` and `DefaultGroupQuota` are not applicable to SMB and dual-protocol volumes. Changing this forces a new resource to be created.
  required final pulumi.Input<String> quotaType,

  /// The NetApp volume ID where the Volume Quota Rule is assigned to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'quotaSizeInKib': quotaSizeInKib,
      'quotaTarget': ?quotaTarget,
      'quotaType': quotaType,
      'volumeId': volumeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      quotaSizeInKib: pulumi.decodeInput(
        map['quotaSizeInKib'],
        pulumi.decodeInt,
      ),
      quotaTarget: pulumi.decodeOptionalInput(
        map['quotaTarget'],
        pulumi.decodeString,
      ),
      quotaType: pulumi.decodeInput(map['quotaType'], pulumi.decodeString),
      volumeId: pulumi.decodeInput(map['volumeId'], pulumi.decodeString),
    );
  }
}
