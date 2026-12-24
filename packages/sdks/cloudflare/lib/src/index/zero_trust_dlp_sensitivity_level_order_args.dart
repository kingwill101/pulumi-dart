// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_dlp_sensitivity_level_order_zero_trust_dlp_sensitivity_level_order_args_doc}
/// The set of arguments for ZeroTrustDlpSensitivityLevelOrder.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_dlp_sensitivity_level_order_zero_trust_dlp_sensitivity_level_order_args_doc}
class const ZeroTrustDlpSensitivityLevelOrderArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<List<String>> levelIds,
  required final pulumi.Input<String> sensitivityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'levelIds': levelIds,
      'sensitivityGroupId': sensitivityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      levelIds: pulumi.decodeInput(
        map['levelIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sensitivityGroupId: pulumi.decodeInput(
        map['sensitivityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
