// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomHttpsConfigurationCustomHttpsConfiguration({
  /// The name of the Key Vault secret representing the full certificate PFX.
  final pulumi.Input<String?>? azureKeyVaultCertificateSecretName,

  /// The version of the Key Vault secret representing the full certificate PFX.
  ///
  /// &gt; **Note:** In order to enable the use of your own custom `HTTPS certificate` you must grant `Azure Front Door Service` access to your key vault. For instructions on how to configure your `Key Vault` correctly please refer to the [product documentation](https://docs.microsoft.com/azure/frontdoor/front-door-custom-domain-https#option-2-use-your-own-certificate).
  final pulumi.Input<String?>? azureKeyVaultCertificateSecretVersion,

  /// The ID of the Key Vault containing the SSL certificate.
  final pulumi.Input<String?>? azureKeyVaultCertificateVaultId,

  /// Certificate source to encrypted `HTTPS` traffic with. Allowed values are `FrontDoor` or `AzureKeyVault`. Defaults to `FrontDoor`.
  ///
  /// The following attributes are only valid if `certificateSource` is set to `AzureKeyVault`:
  final pulumi.Input<String?>? certificateSource,

  /// Minimum client TLS version supported.
  final pulumi.Input<String?>? minimumTlsVersion,
  final pulumi.Input<String?>? provisioningState,
  final pulumi.Input<String?>? provisioningSubstate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureKeyVaultCertificateSecretName': ?azureKeyVaultCertificateSecretName,
      'azureKeyVaultCertificateSecretVersion':
          ?azureKeyVaultCertificateSecretVersion,
      'azureKeyVaultCertificateVaultId': ?azureKeyVaultCertificateVaultId,
      'certificateSource': ?certificateSource,
      'minimumTlsVersion': ?minimumTlsVersion,
      'provisioningState': ?provisioningState,
      'provisioningSubstate': ?provisioningSubstate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureKeyVaultCertificateSecretName: pulumi.decodeOptionalInput(
        map['azureKeyVaultCertificateSecretName'],
        pulumi.decodeString,
      ),
      azureKeyVaultCertificateSecretVersion: pulumi.decodeOptionalInput(
        map['azureKeyVaultCertificateSecretVersion'],
        pulumi.decodeString,
      ),
      azureKeyVaultCertificateVaultId: pulumi.decodeOptionalInput(
        map['azureKeyVaultCertificateVaultId'],
        pulumi.decodeString,
      ),
      certificateSource: pulumi.decodeOptionalInput(
        map['certificateSource'],
        pulumi.decodeString,
      ),
      minimumTlsVersion: pulumi.decodeOptionalInput(
        map['minimumTlsVersion'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      provisioningSubstate: pulumi.decodeOptionalInput(
        map['provisioningSubstate'],
        pulumi.decodeString,
      ),
    );
  }
}
