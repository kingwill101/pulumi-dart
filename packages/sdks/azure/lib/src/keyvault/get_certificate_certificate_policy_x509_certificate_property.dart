// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificate_certificate_policy_x509_certificate_property_subject_alternative_name.dart';

class const GetCertificateCertificatePolicyX509CertificateProperty({
  /// A list of Extended/Enhanced Key Usages.
  required final pulumi.Input<List<String>> extendedKeyUsages,

  /// A list of uses associated with this Key.
  required final pulumi.Input<List<String>> keyUsages,

  /// The Certificate's Subject.
  required final pulumi.Input<String> subject,

  /// A `subjectAlternativeNames` block as defined below.
  required final pulumi.Input<
    List<
      GetCertificateCertificatePolicyX509CertificatePropertySubjectAlternativeName
    >
  >
  subjectAlternativeNames,

  /// The Certificates Validity Period in Months.
  required final pulumi.Input<int> validityInMonths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedKeyUsages': extendedKeyUsages,
      'keyUsages': keyUsages,
      'subject': subject,
      'subjectAlternativeNames':
          pulumi.Input.mapInputValue<
            List<
              GetCertificateCertificatePolicyX509CertificatePropertySubjectAlternativeName
            >,
            List<Map<String, dynamic>>
          >(
            subjectAlternativeNames,
            (value) =>
                pulumi.Input.encodeList<
                  GetCertificateCertificatePolicyX509CertificatePropertySubjectAlternativeName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validityInMonths': validityInMonths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedKeyUsages: pulumi.decodeInput(
        map['extendedKeyUsages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keyUsages: pulumi.decodeInput(
        map['keyUsages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      subjectAlternativeNames: pulumi.decodeInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificateCertificatePolicyX509CertificatePropertySubjectAlternativeName
              .fromMap,
        ),
      ),
      validityInMonths: pulumi.decodeInput(
        map['validityInMonths'],
        pulumi.decodeInt,
      ),
    );
  }
}
