// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_key_vault_properties_response.dart';

/// Certificate resource specific properties
class const CertificateResponseProperties({
  /// Properties for a certificate stored in a Key Vault.
  final pulumi.Input<CertificateKeyVaultPropertiesResponse?>?
  certificateKeyVaultProperties,

  /// The type of the certificate. Allowed values are `ServerSSLCertificate` and `ImagePullTrustedCA`
  final pulumi.Input<String?>? certificateType,

  /// Any errors that occurred during deployment or deployment validation
  required final pulumi.Input<String> deploymentErrors,

  /// Certificate expiration date.
  required final pulumi.Input<String> expirationDate,

  /// Certificate issue Date.
  required final pulumi.Input<String> issueDate,

  /// Certificate issuer.
  required final pulumi.Input<String> issuer,

  /// Provisioning state of the certificate.
  required final pulumi.Input<String> provisioningState,

  /// Public key hash.
  required final pulumi.Input<String> publicKeyHash,

  /// Subject alternative names the certificate applies to.
  required final pulumi.Input<List<String>> subjectAlternativeNames,

  /// Subject name of the certificate.
  required final pulumi.Input<String> subjectName,

  /// Certificate thumbprint.
  required final pulumi.Input<String> thumbprint,

  /// Is the certificate valid?.
  required final pulumi.Input<bool> valid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateKeyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateKeyVaultPropertiesResponse,
            Map<String, dynamic>
          >(certificateKeyVaultProperties, (value) => value.toMap()),
      'certificateType': ?certificateType,
      'deploymentErrors': deploymentErrors,
      'expirationDate': expirationDate,
      'issueDate': issueDate,
      'issuer': issuer,
      'provisioningState': provisioningState,
      'publicKeyHash': publicKeyHash,
      'subjectAlternativeNames': subjectAlternativeNames,
      'subjectName': subjectName,
      'thumbprint': thumbprint,
      'valid': valid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateKeyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['certificateKeyVaultProperties'],
        CertificateKeyVaultPropertiesResponse.fromMap,
      ),
      certificateType: pulumi.decodeOptionalInput(
        map['certificateType'],
        pulumi.decodeString,
      ),
      deploymentErrors: pulumi.decodeInput(
        map['deploymentErrors'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      issueDate: pulumi.decodeInput(map['issueDate'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicKeyHash: pulumi.decodeInput(
        map['publicKeyHash'],
        pulumi.decodeString,
      ),
      subjectAlternativeNames: pulumi.decodeInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subjectName: pulumi.decodeInput(map['subjectName'], pulumi.decodeString),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
      valid: pulumi.decodeInput(map['valid'], pulumi.decodeBool),
    );
  }
}
