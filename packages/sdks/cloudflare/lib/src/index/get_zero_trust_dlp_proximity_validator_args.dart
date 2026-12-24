// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_dlp_proximity_validator_get_zero_trust_dlp_proximity_validator_args_doc}
/// Arguments for getZeroTrustDlpProximityValidator.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_dlp_proximity_validator_get_zero_trust_dlp_proximity_validator_args_doc}
class const GetZeroTrustDlpProximityValidatorArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> validatorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'validatorId': validatorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      validatorId: pulumi.decodeInput(map['validatorId'], pulumi.decodeString),
    );
  }
}
