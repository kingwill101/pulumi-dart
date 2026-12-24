// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the secrets references of encryption key and signing key for ContainerApp Service Authentication/Authorization.
class const EncryptionSettingsResponse({
  /// The secret name which is referenced for EncryptionKey.
  final pulumi.Input<String?>? containerAppAuthEncryptionSecretName,

  /// The secret name which is referenced for SigningKey.
  final pulumi.Input<String?>? containerAppAuthSigningSecretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerAppAuthEncryptionSecretName':
          ?containerAppAuthEncryptionSecretName,
      'containerAppAuthSigningSecretName': ?containerAppAuthSigningSecretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerAppAuthEncryptionSecretName: pulumi.decodeOptionalInput(
        map['containerAppAuthEncryptionSecretName'],
        pulumi.decodeString,
      ),
      containerAppAuthSigningSecretName: pulumi.decodeOptionalInput(
        map['containerAppAuthSigningSecretName'],
        pulumi.decodeString,
      ),
    );
  }
}
