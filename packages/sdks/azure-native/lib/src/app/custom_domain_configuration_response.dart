// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_key_vault_properties_response.dart';

/// Configuration properties for apps environment custom domain
class const CustomDomainConfigurationResponse({
  /// Certificate stored in Azure Key Vault.
  final pulumi.Input<CertificateKeyVaultPropertiesResponse?>?
  certificateKeyVaultProperties,

  /// Certificate password
  final pulumi.Input<String?>? certificatePassword,

  /// PFX or PEM blob
  final pulumi.Input<String?>? certificateValue,

  /// Id used to verify domain name ownership
  required final pulumi.Input<String> customDomainVerificationId,

  /// Dns suffix for the environment domain
  final pulumi.Input<String?>? dnsSuffix,

  /// Certificate expiration date.
  required final pulumi.Input<String> expirationDate,

  /// Subject name of the certificate.
  required final pulumi.Input<String> subjectName,

  /// Certificate thumbprint.
  required final pulumi.Input<String> thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateKeyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateKeyVaultPropertiesResponse,
            Map<String, dynamic>
          >(certificateKeyVaultProperties, (value) => value.toMap()),
      'certificatePassword': ?certificatePassword,
      'certificateValue': ?certificateValue,
      'customDomainVerificationId': customDomainVerificationId,
      'dnsSuffix': ?dnsSuffix,
      'expirationDate': expirationDate,
      'subjectName': subjectName,
      'thumbprint': thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateKeyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['certificateKeyVaultProperties'],
        CertificateKeyVaultPropertiesResponse.fromMap,
      ),
      certificatePassword: pulumi.decodeOptionalInput(
        map['certificatePassword'],
        pulumi.decodeString,
      ),
      certificateValue: pulumi.decodeOptionalInput(
        map['certificateValue'],
        pulumi.decodeString,
      ),
      customDomainVerificationId: pulumi.decodeInput(
        map['customDomainVerificationId'],
        pulumi.decodeString,
      ),
      dnsSuffix: pulumi.decodeOptionalInput(
        map['dnsSuffix'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      subjectName: pulumi.decodeInput(map['subjectName'], pulumi.decodeString),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
    );
  }
}
