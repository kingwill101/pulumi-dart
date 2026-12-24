// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subject_alt_names_response.dart';
import 'subject_response.dart';

/// These values describe fields in an issued X.509 certificate such as the distinguished name, subject alternative names, serial number, and lifetime.
class const SubjectDescriptionResponse({
  /// The serial number encoded in lowercase hexadecimal.
  required final pulumi.Input<String> hexSerialNumber,

  /// For convenience, the actual lifetime of an issued certificate.
  required final pulumi.Input<String> lifetime,

  /// The time after which the certificate is expired. Per RFC 5280, the validity period for a certificate is the period of time from not_before_time through not_after_time, inclusive. Corresponds to 'not_before_time' + 'lifetime' - 1 second.
  required final pulumi.Input<String> notAfterTime,

  /// The time at which the certificate becomes valid.
  required final pulumi.Input<String> notBeforeTime,

  /// Contains distinguished name fields such as the common name, location and / organization.
  required final pulumi.Input<SubjectResponse> subject,

  /// The subject alternative name fields.
  required final pulumi.Input<SubjectAltNamesResponse> subjectAltName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hexSerialNumber': hexSerialNumber,
      'lifetime': lifetime,
      'notAfterTime': notAfterTime,
      'notBeforeTime': notBeforeTime,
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
      hexSerialNumber: pulumi.decodeInput(
        map['hexSerialNumber'],
        pulumi.decodeString,
      ),
      lifetime: pulumi.decodeInput(map['lifetime'], pulumi.decodeString),
      notAfterTime: pulumi.decodeInput(
        map['notAfterTime'],
        pulumi.decodeString,
      ),
      notBeforeTime: pulumi.decodeInput(
        map['notBeforeTime'],
        pulumi.decodeString,
      ),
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
