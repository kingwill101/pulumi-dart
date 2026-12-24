// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_get_public_key_get_public_key_args_doc}
/// Arguments for getPublicKey.
/// {@endtemplate}
/// {@macro pulumi_kms_get_public_key_get_public_key_args_doc}
class const GetPublicKeyArgs({
  /// List of grant tokens.
  final pulumi.Input<List<String>?>? grantTokens,

  /// Key identifier which can be one of the following formats: key ID (e.g., `1234abcd-12ab-34cd-56ef-1234567890ab`), key ARN (e.g., `arn:aws:kms:us-east-1:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`), alias name (e.g., `alias/my-key`), or alias ARN (e.g., `arn:aws:kms:us-east-1:111122223333:alias/my-key`).
  required final pulumi.Input<String> keyId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grantTokens': ?grantTokens,
      'keyId': keyId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grantTokens: pulumi.decodeOptionalInput(
        map['grantTokens'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
