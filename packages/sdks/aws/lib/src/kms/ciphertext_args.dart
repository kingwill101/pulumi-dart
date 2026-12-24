// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_ciphertext_ciphertext_args_doc}
/// The set of arguments for Ciphertext.
/// {@endtemplate}
/// {@macro pulumi_kms_ciphertext_ciphertext_args_doc}
class const CiphertextArgs({
  /// Mapping that makes up the encryption context.
  final pulumi.Input<Map<String, String>?>? context,

  /// Globally unique key ID for the customer master key.
  required final pulumi.Input<String> keyId,

  /// Data to be encrypted. Note that this may show up in logs, and it will be stored in the state file.
  final pulumi.Input<String?>? plaintext,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Data to be encrypted. Note that this may show up in logs. It will not be stored in the state file.
  final pulumi.Input<String?>? plaintextWo,

  /// Triggers a replacement together with `plaintextWo`. Modify this value when a replacement is required.
  final pulumi.Input<String?>? plaintextWoVersion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context': ?context,
      'keyId': keyId,
      'plaintext': ?plaintext,
      'plaintextWo': ?plaintextWo,
      'plaintextWoVersion': ?plaintextWoVersion,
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
      plaintext: pulumi.decodeOptionalInput(
        map['plaintext'],
        pulumi.decodeString,
      ),
      plaintextWo: pulumi.decodeOptionalInput(
        map['plaintextWo'],
        pulumi.decodeString,
      ),
      plaintextWoVersion: pulumi.decodeOptionalInput(
        map['plaintextWoVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
