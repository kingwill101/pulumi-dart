// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_authority_config_subject_config_subject.dart';
import 'get_authority_config_subject_config_subject_alt_name.dart';

class const GetAuthorityConfigSubjectConfig({
  /// The subject alternative name fields.
  required final pulumi.Input<
    List<GetAuthorityConfigSubjectConfigSubjectAltName>
  >
  subjectAltNames,

  /// Contains distinguished name fields such as the location and organization.
  required final pulumi.Input<List<GetAuthorityConfigSubjectConfigSubject>>
  subjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subjectAltNames':
          pulumi.Input.mapInputValue<
            List<GetAuthorityConfigSubjectConfigSubjectAltName>,
            List<Map<String, dynamic>>
          >(
            subjectAltNames,
            (value) =>
                pulumi.Input.encodeList<
                  GetAuthorityConfigSubjectConfigSubjectAltName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subjects':
          pulumi.Input.mapInputValue<
            List<GetAuthorityConfigSubjectConfigSubject>,
            List<Map<String, dynamic>>
          >(
            subjects,
            (value) =>
                pulumi.Input.encodeList<
                  GetAuthorityConfigSubjectConfigSubject,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subjectAltNames: pulumi.decodeInput(
        map['subjectAltNames'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAuthorityConfigSubjectConfigSubjectAltName.fromMap,
        ),
      ),
      subjects: pulumi.decodeInput(
        map['subjects'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAuthorityConfigSubjectConfigSubject.fromMap,
        ),
      ),
    );
  }
}
