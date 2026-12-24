// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_fingerprint_response.dart';
import 'key_id_response.dart';
import 'public_key_response.dart';
import 'subject_description_response.dart';
import 'x509_parameters_response.dart';

/// A CertificateDescription describes an X.509 certificate or CSR that has been issued, as an alternative to using ASN.1 / X.509.
class const CertificateDescriptionResponse({
  /// Describes lists of issuer CA certificate URLs that appear in the "Authority Information Access" extension in the certificate.
  required final pulumi.Input<List<String>> aiaIssuingCertificateUrls,

  /// Identifies the subject_key_id of the parent certificate, per https://tools.ietf.org/html/rfc5280#section-4.2.1.1
  required final pulumi.Input<KeyIdResponse> authorityKeyId,

  /// The hash of the x.509 certificate.
  required final pulumi.Input<CertificateFingerprintResponse> certFingerprint,

  /// Describes a list of locations to obtain CRL information, i.e. the DistributionPoint.fullName described by https://tools.ietf.org/html/rfc5280#section-4.2.1.13
  required final pulumi.Input<List<String>> crlDistributionPoints,

  /// The public key that corresponds to an issued certificate.
  required final pulumi.Input<PublicKeyResponse> publicKey,

  /// Describes some of the values in a certificate that are related to the subject and lifetime.
  required final pulumi.Input<SubjectDescriptionResponse> subjectDescription,

  /// Provides a means of identifiying certificates that contain a particular public key, per https://tools.ietf.org/html/rfc5280#section-4.2.1.2.
  required final pulumi.Input<KeyIdResponse> subjectKeyId,

  /// Describes some of the technical X.509 fields in a certificate.
  required final pulumi.Input<X509ParametersResponse> x509Description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiaIssuingCertificateUrls': aiaIssuingCertificateUrls,
      'authorityKeyId':
          pulumi.Input.mapInputValue<KeyIdResponse, Map<String, dynamic>>(
            authorityKeyId,
            (value) => value.toMap(),
          ),
      'certFingerprint':
          pulumi.Input.mapInputValue<
            CertificateFingerprintResponse,
            Map<String, dynamic>
          >(certFingerprint, (value) => value.toMap()),
      'crlDistributionPoints': crlDistributionPoints,
      'publicKey':
          pulumi.Input.mapInputValue<PublicKeyResponse, Map<String, dynamic>>(
            publicKey,
            (value) => value.toMap(),
          ),
      'subjectDescription':
          pulumi.Input.mapInputValue<
            SubjectDescriptionResponse,
            Map<String, dynamic>
          >(subjectDescription, (value) => value.toMap()),
      'subjectKeyId':
          pulumi.Input.mapInputValue<KeyIdResponse, Map<String, dynamic>>(
            subjectKeyId,
            (value) => value.toMap(),
          ),
      'x509Description':
          pulumi.Input.mapInputValue<
            X509ParametersResponse,
            Map<String, dynamic>
          >(x509Description, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiaIssuingCertificateUrls: pulumi.decodeInput(
        map['aiaIssuingCertificateUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authorityKeyId: pulumi.decodeObjectInput(
        map['authorityKeyId'],
        KeyIdResponse.fromMap,
      ),
      certFingerprint: pulumi.decodeObjectInput(
        map['certFingerprint'],
        CertificateFingerprintResponse.fromMap,
      ),
      crlDistributionPoints: pulumi.decodeInput(
        map['crlDistributionPoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicKey: pulumi.decodeObjectInput(
        map['publicKey'],
        PublicKeyResponse.fromMap,
      ),
      subjectDescription: pulumi.decodeObjectInput(
        map['subjectDescription'],
        SubjectDescriptionResponse.fromMap,
      ),
      subjectKeyId: pulumi.decodeObjectInput(
        map['subjectKeyId'],
        KeyIdResponse.fromMap,
      ),
      x509Description: pulumi.decodeObjectInput(
        map['x509Description'],
        X509ParametersResponse.fromMap,
      ),
    );
  }
}
