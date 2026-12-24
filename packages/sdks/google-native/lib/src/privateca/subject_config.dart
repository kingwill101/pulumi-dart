// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subject.dart';
import 'subject_alt_names.dart';

/// These values are used to create the distinguished name and subject alternative name fields in an X.509 certificate.
class const SubjectConfig({
  /// Optional. Contains distinguished name fields such as the common name, location and organization.
  final pulumi.Input<Subject?>? subject,

  /// Optional. The subject alternative name fields.
  final pulumi.Input<SubjectAltNames?>? subjectAltName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subject':
          ?pulumi.Input.mapOptionalInputValue<Subject, Map<String, dynamic>>(
            subject,
            (value) => value.toMap(),
          ),
      'subjectAltName':
          ?pulumi.Input.mapOptionalInputValue<
            SubjectAltNames,
            Map<String, dynamic>
          >(subjectAltName, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subject: pulumi.decodeOptionalObjectInput(
        map['subject'],
        Subject.fromMap,
      ),
      subjectAltName: pulumi.decodeOptionalObjectInput(
        map['subjectAltName'],
        SubjectAltNames.fromMap,
      ),
    );
  }
}
