// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificate_authority_revocation_configuration.dart';

/// Result data returned by getCertificateAuthority.
class const GetCertificateAuthorityResult({
  final String? arn,

  /// Base64-encoded certificate authority (CA) certificate. Only available after the certificate authority certificate has been imported.
  final String? certificate,

  /// Base64-encoded certificate chain that includes any intermediate certificates and chains up to root on-premises certificate that you used to sign your private CA certificate. The chain does not include your private CA certificate. Only available after the certificate authority certificate has been imported.
  final String? certificateChain,

  /// The base64 PEM-encoded certificate signing request (CSR) for your private CA certificate.
  final String? certificateSigningRequest,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Level of security of the key storage endpoint of the certificate authority.
  final String? keyStorageSecurityStandard,

  /// Date and time after which the certificate authority is not valid. Only available after the certificate authority certificate has been imported.
  final String? notAfter,

  /// Date and time before which the certificate authority is not valid. Only available after the certificate authority certificate has been imported.
  final String? notBefore,
  final String? region,

  /// Nested attribute containing revocation configuration. See `revocationConfiguration` below.
  final List<GetCertificateAuthorityRevocationConfiguration>?
  revocationConfigurations,

  /// Serial number of the certificate authority. Only available after the certificate authority certificate has been imported.
  final String? serial,

  /// Status of the certificate authority.
  final String? status,

  /// Key-value map of user-defined tags that are attached to the certificate authority.
  final Map<String, String>? tags,

  /// Type of the certificate authority.
  final String? type,

  /// Specifies whether the CA issues general-purpose certificates that typically require a revocation mechanism, or short-lived certificates that may optionally omit revocation because they expire quickly.
  final String? usageMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'certificate': ?certificate,
      'certificateChain': ?certificateChain,
      'certificateSigningRequest': ?certificateSigningRequest,
      'id': ?id,
      'keyStorageSecurityStandard': ?keyStorageSecurityStandard,
      'notAfter': ?notAfter,
      'notBefore': ?notBefore,
      'region': ?region,
      'revocationConfigurations': ?switch (revocationConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCertificateAuthorityRevocationConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serial': ?serial,
      'status': ?status,
      'tags': ?tags,
      'type': ?type,
      'usageMode': ?usageMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      certificate: pulumi.decodeOptional(
        map['certificate'],
        pulumi.decodeString,
      ),
      certificateChain: pulumi.decodeOptional(
        map['certificateChain'],
        pulumi.decodeString,
      ),
      certificateSigningRequest: pulumi.decodeOptional(
        map['certificateSigningRequest'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyStorageSecurityStandard: pulumi.decodeOptional(
        map['keyStorageSecurityStandard'],
        pulumi.decodeString,
      ),
      notAfter: pulumi.decodeOptional(map['notAfter'], pulumi.decodeString),
      notBefore: pulumi.decodeOptional(map['notBefore'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      revocationConfigurations: pulumi.decodeOptional(
        map['revocationConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificateAuthorityRevocationConfiguration.fromMap,
        ),
      ),
      serial: pulumi.decodeOptional(map['serial'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      usageMode: pulumi.decodeOptional(map['usageMode'], pulumi.decodeString),
    );
  }
}
