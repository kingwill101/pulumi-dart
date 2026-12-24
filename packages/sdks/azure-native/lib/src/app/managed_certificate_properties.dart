// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Certificate resource specific properties
class const ManagedCertificateProperties({
  /// Selected type of domain control validation for managed certificates.
  final pulumi.Input<dynamic>? domainControlValidation,

  /// Subject name of the certificate.
  final pulumi.Input<String?>? subjectName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainControlValidation': ?domainControlValidation,
      'subjectName': ?subjectName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainControlValidation: pulumi.decodeOptionalInput(
        map['domainControlValidation'],
        (value) => value,
      ),
      subjectName: pulumi.decodeOptionalInput(
        map['subjectName'],
        pulumi.decodeString,
      ),
    );
  }
}
