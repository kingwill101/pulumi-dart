// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// User details for an organization
class const LiftrBaseUserDetails({
  /// Email address of the user
  final pulumi.Input<String?>? emailAddress,

  /// First name of the user
  final pulumi.Input<String?>? firstName,

  /// Last name of the user
  final pulumi.Input<String?>? lastName,

  /// User's phone number
  final pulumi.Input<String?>? phoneNumber,

  /// User's principal name
  final pulumi.Input<String?>? upn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailAddress': ?emailAddress,
      'firstName': ?firstName,
      'lastName': ?lastName,
      'phoneNumber': ?phoneNumber,
      'upn': ?upn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailAddress: pulumi.decodeOptionalInput(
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
      phoneNumber: pulumi.decodeOptionalInput(
        map['phoneNumber'],
        pulumi.decodeString,
      ),
      upn: pulumi.decodeOptionalInput(map['upn'], pulumi.decodeString),
    );
  }
}
