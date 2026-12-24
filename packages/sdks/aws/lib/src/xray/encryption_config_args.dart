// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_xray_encryption_config_encryption_config_args_doc}
/// The set of arguments for EncryptionConfig.
/// {@endtemplate}
/// {@macro pulumi_xray_encryption_config_encryption_config_args_doc}
class const EncryptionConfigArgs({
  /// AWS KMS customer master key (CMK) ARN.
  final pulumi.Input<String?>? keyId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Type of encryption. Set to `KMS` to use your own key for encryption. Set to `NONE` for default encryption.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyId': ?keyId, 'region': ?region, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
