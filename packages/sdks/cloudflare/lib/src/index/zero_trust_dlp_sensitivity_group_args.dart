// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_dlp_sensitivity_group_zero_trust_dlp_sensitivity_group_args_doc}
/// The set of arguments for ZeroTrustDlpSensitivityGroup.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_dlp_sensitivity_group_zero_trust_dlp_sensitivity_group_args_doc}
class const ZeroTrustDlpSensitivityGroupArgs({
  required final pulumi.Input<String> accountId,
  final pulumi.Input<String?>? description,
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': ?description,
      'name': name,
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
    );
  }
}
