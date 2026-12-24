// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The contact detail class.
class const ContactDetailResponse({
  /// The e-mail address of the contact.
  final pulumi.Input<String?>? email,

  /// The phone number of the contact.
  final pulumi.Input<String?>? phone,

  /// The role of the contact.
  final pulumi.Input<String?>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': ?email, 'phone': ?phone, 'role': ?role};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeString),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
    );
  }
}
