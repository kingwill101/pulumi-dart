// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_get_crypto_key_iam_policy_get_crypto_key_iam_policy_args_doc}
/// Arguments for getCryptoKeyIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_kms_get_crypto_key_iam_policy_get_crypto_key_iam_policy_args_doc}
class const GetCryptoKeyIamPolicyArgs({
  /// The crypto key ID, in the form
  required final pulumi.Input<String> cryptoKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cryptoKeyId': cryptoKeyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoKeyId: pulumi.decodeInput(map['cryptoKeyId'], pulumi.decodeString),
    );
  }
}
