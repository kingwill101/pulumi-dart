// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_certificate_policy_x509_certificate_properties_subject_alternative_names.dart';

class const CertificateCertificatePolicyX509CertificateProperties({
  /// A list of Extended/Enhanced Key Usages.
  final pulumi.Input<List<String>?>? extendedKeyUsages,

  /// A list of uses associated with this Key. Possible values include `cRLSign`, `dataEncipherment`, `decipherOnly`, `digitalSignature`, `encipherOnly`, `keyAgreement`, `keyCertSign`, `keyEncipherment` and `nonRepudiation` and are case-sensitive.
  required final pulumi.Input<List<String>> keyUsages,

  /// The Certificate's Subject.
  required final pulumi.Input<String> subject,

  /// A `subjectAlternativeNames` block as defined below.
  final pulumi.Input<
    CertificateCertificatePolicyX509CertificatePropertiesSubjectAlternativeNames?
  >?
  subjectAlternativeNames,

  /// The Certificates Validity Period in Months.
  required final pulumi.Input<int> validityInMonths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedKeyUsages': ?extendedKeyUsages,
      'keyUsages': keyUsages,
      'subject': subject,
      'subjectAlternativeNames':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateCertificatePolicyX509CertificatePropertiesSubjectAlternativeNames,
            Map<String, dynamic>
          >(subjectAlternativeNames, (value) => value.toMap()),
      'validityInMonths': validityInMonths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedKeyUsages: pulumi.decodeOptionalInput(
        map['extendedKeyUsages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keyUsages: pulumi.decodeInput(
        map['keyUsages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      subjectAlternativeNames: pulumi.decodeOptionalObjectInput(
        map['subjectAlternativeNames'],
        CertificateCertificatePolicyX509CertificatePropertiesSubjectAlternativeNames
            .fromMap,
      ),
      validityInMonths: pulumi.decodeInput(
        map['validityInMonths'],
        pulumi.decodeInt,
      ),
    );
  }
}
