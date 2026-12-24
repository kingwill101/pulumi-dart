// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The application package contact information.
class const ApplicationPackageContactResponse({
  /// The contact name.
  final pulumi.Input<String?>? contactName,

  /// The contact email.
  required final pulumi.Input<String> email,

  /// The contact phone number.
  required final pulumi.Input<String> phone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactName': ?contactName,
      'email': email,
      'phone': phone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactName: pulumi.decodeOptionalInput(
        map['contactName'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      phone: pulumi.decodeInput(map['phone'], pulumi.decodeString),
    );
  }
}
