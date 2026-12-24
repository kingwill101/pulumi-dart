// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_dlp_sensitivity_group_get_zero_trust_dlp_sensitivity_group_args_doc}
/// Arguments for getZeroTrustDlpSensitivityGroup.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_dlp_sensitivity_group_get_zero_trust_dlp_sensitivity_group_args_doc}
class const GetZeroTrustDlpSensitivityGroupArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> sensitivityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'sensitivityGroupId': sensitivityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      sensitivityGroupId: pulumi.decodeInput(
        map['sensitivityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
