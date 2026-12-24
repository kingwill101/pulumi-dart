// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subject_alt_names_response.dart';
import 'subject_response.dart';

/// These values are used to create the distinguished name and subject alternative name fields in an X.509 certificate.
class const SubjectConfigResponse({
  /// Optional. Contains distinguished name fields such as the common name, location and organization.
  required final pulumi.Input<SubjectResponse> subject,

  /// Optional. The subject alternative name fields.
  required final pulumi.Input<SubjectAltNamesResponse> subjectAltName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subject':
          pulumi.Input.mapInputValue<SubjectResponse, Map<String, dynamic>>(
            subject,
            (value) => value.toMap(),
          ),
      'subjectAltName':
          pulumi.Input.mapInputValue<
            SubjectAltNamesResponse,
            Map<String, dynamic>
          >(subjectAltName, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subject: pulumi.decodeObjectInput(
        map['subject'],
        SubjectResponse.fromMap,
      ),
      subjectAltName: pulumi.decodeObjectInput(
        map['subjectAltName'],
        SubjectAltNamesResponse.fromMap,
      ),
    );
  }
}
