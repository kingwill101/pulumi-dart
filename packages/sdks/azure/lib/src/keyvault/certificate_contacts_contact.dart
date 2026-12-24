// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateContactsContact({
  /// E-mail address of the contact.
  required final pulumi.Input<String> email,

  /// Name of the contact.
  final pulumi.Input<String?>? name,

  /// Phone number of the contact.
  final pulumi.Input<String?>? phone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': email, 'name': ?name, 'phone': ?phone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeString),
    );
  }
}
