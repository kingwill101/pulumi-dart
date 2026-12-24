// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMonitorUser({
  /// Country of the user.
  required final pulumi.Input<String> country,

  /// Email of the user used by Dynatrace for contacting them if needed.
  required final pulumi.Input<String> email,

  /// First name of the user.
  required final pulumi.Input<String> firstName,

  /// Last name of the user.
  required final pulumi.Input<String> lastName,

  /// phone number of the user by Dynatrace for contacting them if needed.
  required final pulumi.Input<String> phoneNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'country': country,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      country: pulumi.decodeInput(map['country'], pulumi.decodeString),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeInput(map['firstName'], pulumi.decodeString),
      lastName: pulumi.decodeInput(map['lastName'], pulumi.decodeString),
      phoneNumber: pulumi.decodeInput(map['phoneNumber'], pulumi.decodeString),
    );
  }
}
