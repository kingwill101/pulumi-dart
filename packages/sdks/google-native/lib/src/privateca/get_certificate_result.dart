// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_config_response.dart';
import 'certificate_description_response.dart';
import 'revocation_details_response.dart';

/// Result data returned by getCertificate.
class const GetCertificateResult({
  /// A structured description of the issued X.509 certificate.
  final CertificateDescriptionResponse? certificateDescription,

  /// Immutable. The resource name for a CertificateTemplate used to issue this certificate, in the format `projects/*/locations/*/certificateTemplates/*`. If this is specified, the caller must have the necessary permission to use this template. If this is omitted, no template will be used. This template must be in the same location as the Certificate.
  final String? certificateTemplate,

  /// Immutable. A description of the certificate and key that does not require X.509 or ASN.1.
  final CertificateConfigResponse? config,

  /// The time at which this Certificate was created.
  final String? createTime,

  /// The resource name of the issuing CertificateAuthority in the format `projects/*/locations/*/caPools/*/certificateAuthorities/*`.
  final String? issuerCertificateAuthority,

  /// Optional. Labels with user-defined metadata.
  final Map<String, String>? labels,

  /// Immutable. The desired lifetime of a certificate. Used to create the "not_before_time" and "not_after_time" fields inside an X.509 certificate. Note that the lifetime may be truncated if it would extend past the life of any certificate authority in the issuing chain.
  final String? lifetime,

  /// The resource name for this Certificate in the format `projects/*/locations/*/caPools/*/certificates/*`.
  final String? name,

  /// The pem-encoded, signed X.509 certificate.
  final String? pemCertificate,

  /// The chain that may be used to verify the X.509 certificate. Expected to be in issuer-to-root order according to RFC 5246.
  final List<String>? pemCertificateChain,

  /// Immutable. A pem-encoded X.509 certificate signing request (CSR).
  final String? pemCsr,

  /// Details regarding the revocation of this Certificate. This Certificate is considered revoked if and only if this field is present.
  final RevocationDetailsResponse? revocationDetails,

  /// Immutable. Specifies how the Certificate's identity fields are to be decided. If this is omitted, the `DEFAULT` subject mode will be used.
  final String? subjectMode,

  /// The time at which this Certificate was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateDescription': ?certificateDescription?.toMap(),
      'certificateTemplate': ?certificateTemplate,
      'config': ?config?.toMap(),
      'createTime': ?createTime,
      'issuerCertificateAuthority': ?issuerCertificateAuthority,
      'labels': ?labels,
      'lifetime': ?lifetime,
      'name': ?name,
      'pemCertificate': ?pemCertificate,
      'pemCertificateChain': ?pemCertificateChain,
      'pemCsr': ?pemCsr,
      'revocationDetails': ?revocationDetails?.toMap(),
      'subjectMode': ?subjectMode,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateDescription: pulumi.decodeNullableObject(
        map['certificateDescription'],
        CertificateDescriptionResponse.fromMap,
      ),
      certificateTemplate: pulumi.decodeOptional(
        map['certificateTemplate'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeNullableObject(
        map['config'],
        CertificateConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      issuerCertificateAuthority: pulumi.decodeOptional(
        map['issuerCertificateAuthority'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lifetime: pulumi.decodeOptional(map['lifetime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pemCertificate: pulumi.decodeOptional(
        map['pemCertificate'],
        pulumi.decodeString,
      ),
      pemCertificateChain: pulumi.decodeOptional(
        map['pemCertificateChain'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pemCsr: pulumi.decodeOptional(map['pemCsr'], pulumi.decodeString),
      revocationDetails: pulumi.decodeNullableObject(
        map['revocationDetails'],
        RevocationDetailsResponse.fromMap,
      ),
      subjectMode: pulumi.decodeOptional(
        map['subjectMode'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
