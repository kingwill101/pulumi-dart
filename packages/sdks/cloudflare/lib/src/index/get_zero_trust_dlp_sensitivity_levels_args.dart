// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_dlp_sensitivity_levels_get_zero_trust_dlp_sensitivity_levels_args_doc}
/// Arguments for getZeroTrustDlpSensitivityLevels.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_dlp_sensitivity_levels_get_zero_trust_dlp_sensitivity_levels_args_doc}
class const GetZeroTrustDlpSensitivityLevelsArgs({
  required final pulumi.Input<String> accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,
  required final pulumi.Input<String> sensitivityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'maxItems': ?maxItems,
      'sensitivityGroupId': sensitivityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      sensitivityGroupId: pulumi.decodeInput(
        map['sensitivityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
