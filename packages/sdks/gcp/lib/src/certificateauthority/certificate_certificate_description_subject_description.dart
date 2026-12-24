// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_certificate_description_subject_description_subject.dart';
import 'certificate_certificate_description_subject_description_subject_alt_name.dart';

class const CertificateCertificateDescriptionSubjectDescription({
  /// (Output)
  /// The serial number encoded in lowercase hexadecimal.
  final pulumi.Input<String?>? hexSerialNumber,

  /// The desired lifetime of the CA certificate. Used to create the "notBeforeTime" and
  /// "notAfterTime" fields inside an X.509 certificate. A duration in seconds with up to nine
  /// fractional digits, terminated by 's'. Example: "3.5s".
  final pulumi.Input<String?>? lifetime,

  /// (Output)
  /// The time at which the certificate expires.
  final pulumi.Input<String?>? notAfterTime,

  /// (Output)
  /// The time at which the certificate becomes valid.
  final pulumi.Input<String?>? notBeforeTime,

  /// (Output)
  /// The subject alternative name fields.
  /// Structure is documented below.
  final pulumi.Input<
    List<CertificateCertificateDescriptionSubjectDescriptionSubjectAltName>?
  >?
  subjectAltNames,

  /// (Output)
  /// Contains distinguished name fields such as the location and organization.
  /// Structure is documented below.
  final pulumi.Input<
    List<CertificateCertificateDescriptionSubjectDescriptionSubject>?
  >?
  subjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hexSerialNumber': ?hexSerialNumber,
      'lifetime': ?lifetime,
      'notAfterTime': ?notAfterTime,
      'notBeforeTime': ?notBeforeTime,
      'subjectAltNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CertificateCertificateDescriptionSubjectDescriptionSubjectAltName
            >,
            List<Map<String, dynamic>>
          >(
            subjectAltNames,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateCertificateDescriptionSubjectDescriptionSubjectAltName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subjects':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateCertificateDescriptionSubjectDescriptionSubject>,
            List<Map<String, dynamic>>
          >(
            subjects,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateCertificateDescriptionSubjectDescriptionSubject,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hexSerialNumber: pulumi.decodeOptionalInput(
        map['hexSerialNumber'],
        pulumi.decodeString,
      ),
      lifetime: pulumi.decodeOptionalInput(
        map['lifetime'],
        pulumi.decodeString,
      ),
      notAfterTime: pulumi.decodeOptionalInput(
        map['notAfterTime'],
        pulumi.decodeString,
      ),
      notBeforeTime: pulumi.decodeOptionalInput(
        map['notBeforeTime'],
        pulumi.decodeString,
      ),
      subjectAltNames: pulumi.decodeOptionalInput(
        map['subjectAltNames'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateCertificateDescriptionSubjectDescriptionSubjectAltName
              .fromMap,
        ),
      ),
      subjects: pulumi.decodeOptionalInput(
        map['subjects'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateCertificateDescriptionSubjectDescriptionSubject.fromMap,
        ),
      ),
    );
  }
}
