// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificatePackDcvDelegationRecord({
  /// The CNAME record hostname for DCV delegation.
  final pulumi.Input<String?>? cname,

  /// The CNAME record target value for DCV delegation.
  final pulumi.Input<String?>? cnameTarget,

  /// The set of email addresses that the certificate authority (CA) will use to complete domain validation.
  final pulumi.Input<List<String>?>? emails,

  /// The content that the certificate authority (CA) will expect to find at the httpUrl during the domain validation.
  final pulumi.Input<String?>? httpBody,

  /// The url that will be checked during domain validation.
  final pulumi.Input<String?>? httpUrl,

  /// Status of the validation record.
  final pulumi.Input<String?>? status,

  /// The hostname that the certificate authority (CA) will check for a TXT record during domain validation .
  final pulumi.Input<String?>? txtName,

  /// The TXT record that the certificate authority (CA) will check during domain validation.
  final pulumi.Input<String?>? txtValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cname': ?cname,
      'cnameTarget': ?cnameTarget,
      'emails': ?emails,
      'httpBody': ?httpBody,
      'httpUrl': ?httpUrl,
      'status': ?status,
      'txtName': ?txtName,
      'txtValue': ?txtValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cname: pulumi.decodeOptionalInput(map['cname'], pulumi.decodeString),
      cnameTarget: pulumi.decodeOptionalInput(
        map['cnameTarget'],
        pulumi.decodeString,
      ),
      emails: pulumi.decodeOptionalInput(
        map['emails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      httpBody: pulumi.decodeOptionalInput(
        map['httpBody'],
        pulumi.decodeString,
      ),
      httpUrl: pulumi.decodeOptionalInput(map['httpUrl'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      txtName: pulumi.decodeOptionalInput(map['txtName'], pulumi.decodeString),
      txtValue: pulumi.decodeOptionalInput(
        map['txtValue'],
        pulumi.decodeString,
      ),
    );
  }
}
