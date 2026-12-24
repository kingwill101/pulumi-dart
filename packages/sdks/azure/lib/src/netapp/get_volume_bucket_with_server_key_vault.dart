// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVolumeBucketWithServerKeyVault({
  /// The URI of the Azure Key Vault that stores the bucket server certificate.
  required final pulumi.Input<String> certificateKeyVaultUri,

  /// The name of the certificate object inside the Key Vault.
  required final pulumi.Input<String> certificateName,

  /// The URI of the Azure Key Vault used to store the generated bucket access and secret keys.
  required final pulumi.Input<String> credentialsKeyVaultUri,

  /// The name of the secret in `credentialsKeyVaultUri` that stores the generated bucket credentials.
  required final pulumi.Input<String> credentialsSecretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateKeyVaultUri': certificateKeyVaultUri,
      'certificateName': certificateName,
      'credentialsKeyVaultUri': credentialsKeyVaultUri,
      'credentialsSecretName': credentialsSecretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateKeyVaultUri: pulumi.decodeInput(
        map['certificateKeyVaultUri'],
        pulumi.decodeString,
      ),
      certificateName: pulumi.decodeInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      credentialsKeyVaultUri: pulumi.decodeInput(
        map['credentialsKeyVaultUri'],
        pulumi.decodeString,
      ),
      credentialsSecretName: pulumi.decodeInput(
        map['credentialsSecretName'],
        pulumi.decodeString,
      ),
    );
  }
}
