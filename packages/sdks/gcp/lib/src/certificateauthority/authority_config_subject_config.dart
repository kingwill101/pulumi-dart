// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authority_config_subject_config_subject.dart';
import 'authority_config_subject_config_subject_alt_name.dart';

class const AuthorityConfigSubjectConfig({
  /// Contains distinguished name fields such as the location and organization.
  /// Structure is documented below.
  required final pulumi.Input<AuthorityConfigSubjectConfigSubject> subject,

  /// The subject alternative name fields.
  /// Structure is documented below.
  final pulumi.Input<AuthorityConfigSubjectConfigSubjectAltName?>?
  subjectAltName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subject':
          pulumi.Input.mapInputValue<
            AuthorityConfigSubjectConfigSubject,
            Map<String, dynamic>
          >(subject, (value) => value.toMap()),
      'subjectAltName':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorityConfigSubjectConfigSubjectAltName,
            Map<String, dynamic>
          >(subjectAltName, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subject: pulumi.decodeObjectInput(
        map['subject'],
        AuthorityConfigSubjectConfigSubject.fromMap,
      ),
      subjectAltName: pulumi.decodeOptionalObjectInput(
        map['subjectAltName'],
        AuthorityConfigSubjectConfigSubjectAltName.fromMap,
      ),
    );
  }
}
