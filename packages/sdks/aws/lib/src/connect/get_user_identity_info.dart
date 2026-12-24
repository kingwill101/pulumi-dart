// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserIdentityInfo({
  /// The email address.
  required final pulumi.Input<String> email,

  /// The first name.
  required final pulumi.Input<String> firstName,

  /// The last name.
  required final pulumi.Input<String> lastName,

  /// The secondary email address. If present, email notifications will be sent to this email address instead of the primary one.
  required final pulumi.Input<String> secondaryEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'secondaryEmail': secondaryEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeInput(map['firstName'], pulumi.decodeString),
      lastName: pulumi.decodeInput(map['lastName'], pulumi.decodeString),
      secondaryEmail: pulumi.decodeInput(
        map['secondaryEmail'],
        pulumi.decodeString,
      ),
    );
  }
}
