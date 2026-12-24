// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_volume_quota_rule_get_volume_quota_rule_args_doc}
/// Arguments for getVolumeQuotaRule.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_volume_quota_rule_get_volume_quota_rule_args_doc}
class const GetVolumeQuotaRuleArgs({
  /// The name of this Volume Quota Rule.
  required final pulumi.Input<String> name,

  /// The NetApp volume ID where the Volume Quota Rule is assigned to.
  required final pulumi.Input<String> volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'volumeId': volumeId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      volumeId: pulumi.decodeInput(map['volumeId'], pulumi.decodeString),
    );
  }
}
