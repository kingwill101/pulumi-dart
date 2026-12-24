// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Certificate resource specific properties
class const ManagedCertificateResponseProperties({
  /// Selected type of domain control validation for managed certificates.
  final pulumi.Input<String?>? domainControlValidation,

  /// Any error occurred during the certificate provision.
  required final pulumi.Input<String> error,

  /// Provisioning state of the certificate.
  required final pulumi.Input<String> provisioningState,

  /// Subject name of the certificate.
  final pulumi.Input<String?>? subjectName,

  /// A TXT token used for DNS TXT domain control validation when issuing this type of managed certificates.
  required final pulumi.Input<String> validationToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainControlValidation': ?domainControlValidation,
      'error': error,
      'provisioningState': provisioningState,
      'subjectName': ?subjectName,
      'validationToken': validationToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainControlValidation: pulumi.decodeOptionalInput(
        map['domainControlValidation'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeInput(map['error'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      subjectName: pulumi.decodeOptionalInput(
        map['subjectName'],
        pulumi.decodeString,
      ),
      validationToken: pulumi.decodeInput(
        map['validationToken'],
        pulumi.decodeString,
      ),
    );
  }
}
