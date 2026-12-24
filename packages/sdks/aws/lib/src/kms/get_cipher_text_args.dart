// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_get_cipher_text_get_cipher_text_args_doc}
/// Arguments for getCipherText.
/// {@endtemplate}
/// {@macro pulumi_kms_get_cipher_text_get_cipher_text_args_doc}
class const GetCipherTextArgs({
  /// Mapping that makes up the encryption context.
  final pulumi.Input<Map<String, String>?>? context,

  /// Globally unique key ID for the customer master key.
  required final pulumi.Input<String> keyId,

  /// Data to be encrypted. Note that this may show up in logs, and it will be stored in the state file.
  required final pulumi.Input<String> plaintext,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context': ?context,
      'keyId': keyId,
      'plaintext': plaintext,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeOptionalInput(
        map['context'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      plaintext: pulumi.decodeInput(map['plaintext'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
