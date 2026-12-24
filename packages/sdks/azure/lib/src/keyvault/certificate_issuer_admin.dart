// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateIssuerAdmin({
  /// E-mail address of the admin.
  required final pulumi.Input<String> emailAddress,

  /// First name of the admin.
  final pulumi.Input<String?>? firstName,

  /// Last name of the admin.
  final pulumi.Input<String?>? lastName,

  /// Phone number of the admin.
  final pulumi.Input<String?>? phone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailAddress': emailAddress,
      'firstName': ?firstName,
      'lastName': ?lastName,
      'phone': ?phone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailAddress: pulumi.decodeInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      firstName: pulumi.decodeOptionalInput(
        map['firstName'],
        pulumi.decodeString,
      ),
      lastName: pulumi.decodeOptionalInput(
        map['lastName'],
        pulumi.decodeString,
      ),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeString),
    );
  }
}
