// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitorUser({
  /// Specifies the user Email. Changing this forces a new Azure Native New Relic Monitor to be created.
  required final pulumi.Input<String> email,

  /// Specifies the first name. Changing this forces a new Azure Native New Relic Monitor to be created.
  required final pulumi.Input<String> firstName,

  /// Specifies the last name. Changing this forces a new Azure Native New Relic Monitor to be created.
  required final pulumi.Input<String> lastName,

  /// Specifies the contact phone number. Changing this forces a new Azure Native New Relic Monitor to be created.
  required final pulumi.Input<String> phoneNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeInput(map['firstName'], pulumi.decodeString),
      lastName: pulumi.decodeInput(map['lastName'], pulumi.decodeString),
      phoneNumber: pulumi.decodeInput(map['phoneNumber'], pulumi.decodeString),
    );
  }
}
