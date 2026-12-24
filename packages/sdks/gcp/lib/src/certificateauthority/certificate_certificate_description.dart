// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_certificate_description_authority_key_id.dart';
import 'certificate_certificate_description_cert_fingerprint.dart';
import 'certificate_certificate_description_public_key.dart';
import 'certificate_certificate_description_subject_description.dart';
import 'certificate_certificate_description_subject_key_id.dart';
import 'certificate_certificate_description_x509_description.dart';

class const CertificateCertificateDescription({
  /// (Output)
  /// Describes lists of issuer CA certificate URLs that appear in the "Authority Information Access" extension in the certificate.
  final pulumi.Input<List<String>?>? aiaIssuingCertificateUrls,

  /// (Output)
  /// Identifies the subjectKeyId of the parent certificate, per https://tools.ietf.org/html/rfc5280#section-4.2.1.1
  /// Structure is documented below.
  final pulumi.Input<List<CertificateCertificateDescriptionAuthorityKeyId>?>?
  authorityKeyIds,

  /// (Output)
  /// The hash of the x.509 certificate.
  /// Structure is documented below.
  final pulumi.Input<List<CertificateCertificateDescriptionCertFingerprint>?>?
  certFingerprints,

  /// (Output)
  /// Describes a list of locations to obtain CRL information, i.e. the DistributionPoint.fullName described by https://tools.ietf.org/html/rfc5280#section-4.2.1.13
  final pulumi.Input<List<String>?>? crlDistributionPoints,

  /// (Output)
  /// A PublicKey describes a public key.
  /// Structure is documented below.
  final pulumi.Input<List<CertificateCertificateDescriptionPublicKey>?>?
  publicKeys,

  /// (Output)
  /// Describes some of the values in a certificate that are related to the subject and lifetime.
  /// Structure is documented below.
  final pulumi.Input<
    List<CertificateCertificateDescriptionSubjectDescription>?
  >?
  subjectDescriptions,

  /// (Output)
  /// Provides a means of identifiying certificates that contain a particular public key, per https://tools.ietf.org/html/rfc5280#section-4.2.1.2.
  /// Structure is documented below.
  final pulumi.Input<List<CertificateCertificateDescriptionSubjectKeyId>?>?
  subjectKeyIds,

  /// (Output)
  /// A structured description of the issued X.509 certificate.
  /// Structure is documented below.
  final pulumi.Input<List<CertificateCertificateDescriptionX509Description>?>?
  x509Descriptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiaIssuingCertificateUrls': ?aiaIssuingCertificateUrls,
      'authorityKeyIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateCertificateDescriptionAuthorityKeyId>,
            List<Map<String, dynamic>>
          >(
            authorityKeyIds,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateCertificateDescriptionAuthorityKeyId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'certFingerprints':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateCertificateDescriptionCertFingerprint>,
            List<Map<String, dynamic>>
          >(
            certFingerprints,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateCertificateDescriptionCertFingerprint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'crlDistributionPoints': ?crlDistributionPoints,
      'publicKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateCertificateDescriptionPublicKey>,
            List<Map<String, dynamic>>
          >(
            publicKeys,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateCertificateDescriptionPublicKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subjectDescriptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateCertificateDescriptionSubjectDescription>,
            List<Map<String, dynamic>>
          >(
            subjectDescriptions,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateCertificateDescriptionSubjectDescription,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subjectKeyIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateCertificateDescriptionSubjectKeyId>,
            List<Map<String, dynamic>>
          >(
            subjectKeyIds,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateCertificateDescriptionSubjectKeyId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'x509Descriptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateCertificateDescriptionX509Description>,
            List<Map<String, dynamic>>
          >(
            x509Descriptions,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateCertificateDescriptionX509Description,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiaIssuingCertificateUrls: pulumi.decodeOptionalInput(
        map['aiaIssuingCertificateUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authorityKeyIds: pulumi.decodeOptionalInput(
        map['authorityKeyIds'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateCertificateDescriptionAuthorityKeyId.fromMap,
        ),
      ),
      certFingerprints: pulumi.decodeOptionalInput(
        map['certFingerprints'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateCertificateDescriptionCertFingerprint.fromMap,
        ),
      ),
      crlDistributionPoints: pulumi.decodeOptionalInput(
        map['crlDistributionPoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicKeys: pulumi.decodeOptionalInput(
        map['publicKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateCertificateDescriptionPublicKey.fromMap,
        ),
      ),
      subjectDescriptions: pulumi.decodeOptionalInput(
        map['subjectDescriptions'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateCertificateDescriptionSubjectDescription.fromMap,
        ),
      ),
      subjectKeyIds: pulumi.decodeOptionalInput(
        map['subjectKeyIds'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateCertificateDescriptionSubjectKeyId.fromMap,
        ),
      ),
      x509Descriptions: pulumi.decodeOptionalInput(
        map['x509Descriptions'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateCertificateDescriptionX509Description.fromMap,
        ),
      ),
    );
  }
}
