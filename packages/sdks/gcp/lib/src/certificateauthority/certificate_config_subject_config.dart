// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_config_subject_config_subject.dart';
import 'certificate_config_subject_config_subject_alt_name.dart';

class const CertificateConfigSubjectConfig({
  /// Contains distinguished name fields such as the location and organization.
  /// Structure is documented below.
  required final pulumi.Input<CertificateConfigSubjectConfigSubject> subject,

  /// The subject alternative name fields.
  /// Structure is documented below.
  final pulumi.Input<CertificateConfigSubjectConfigSubjectAltName?>?
  subjectAltName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subject':
          pulumi.Input.mapInputValue<
            CertificateConfigSubjectConfigSubject,
            Map<String, dynamic>
          >(subject, (value) => value.toMap()),
      'subjectAltName':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateConfigSubjectConfigSubjectAltName,
            Map<String, dynamic>
          >(subjectAltName, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subject: pulumi.decodeObjectInput(
        map['subject'],
        CertificateConfigSubjectConfigSubject.fromMap,
      ),
      subjectAltName: pulumi.decodeOptionalObjectInput(
        map['subjectAltName'],
        CertificateConfigSubjectConfigSubjectAltName.fromMap,
      ),
    );
  }
}
