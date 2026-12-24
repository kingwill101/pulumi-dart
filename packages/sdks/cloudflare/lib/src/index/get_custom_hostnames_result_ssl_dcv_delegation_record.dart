// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCustomHostnamesResultSslDcvDelegationRecord({
  /// The CNAME record hostname for DCV delegation.
  required final pulumi.Input<String> cname,

  /// The CNAME record target value for DCV delegation.
  required final pulumi.Input<String> cnameTarget,

  /// The set of email addresses that the certificate authority (CA) will use to complete domain validation.
  required final pulumi.Input<List<String>> emails,

  /// The content that the certificate authority (CA) will expect to find at the httpUrl during the domain validation.
  required final pulumi.Input<String> httpBody,

  /// The url that will be checked during domain validation.
  required final pulumi.Input<String> httpUrl,

  /// Status of the validation record.
  required final pulumi.Input<String> status,

  /// The hostname that the certificate authority (CA) will check for a TXT record during domain validation .
  required final pulumi.Input<String> txtName,

  /// The TXT record that the certificate authority (CA) will check during domain validation.
  required final pulumi.Input<String> txtValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cname': cname,
      'cnameTarget': cnameTarget,
      'emails': emails,
      'httpBody': httpBody,
      'httpUrl': httpUrl,
      'status': status,
      'txtName': txtName,
      'txtValue': txtValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cname: pulumi.decodeInput(map['cname'], pulumi.decodeString),
      cnameTarget: pulumi.decodeInput(map['cnameTarget'], pulumi.decodeString),
      emails: pulumi.decodeInput(
        map['emails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      httpBody: pulumi.decodeInput(map['httpBody'], pulumi.decodeString),
      httpUrl: pulumi.decodeInput(map['httpUrl'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      txtName: pulumi.decodeInput(map['txtName'], pulumi.decodeString),
      txtValue: pulumi.decodeInput(map['txtValue'], pulumi.decodeString),
    );
  }
}
