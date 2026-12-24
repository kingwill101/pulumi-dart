// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_dlp_sensitivity_level_zero_trust_dlp_sensitivity_level_args_doc}
/// The set of arguments for ZeroTrustDlpSensitivityLevel.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_dlp_sensitivity_level_zero_trust_dlp_sensitivity_level_args_doc}
class const ZeroTrustDlpSensitivityLevelArgs({
  required final pulumi.Input<String> accountId,
  final pulumi.Input<String?>? description,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> sensitivityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': ?description,
      'name': name,
      'sensitivityGroupId': sensitivityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sensitivityGroupId: pulumi.decodeInput(
        map['sensitivityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
