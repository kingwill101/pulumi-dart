// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Subscriber detail
class const UserDetailResponse({
  /// AAD email address
  final pulumi.Input<String?>? aadEmail,

  /// Email address
  required final pulumi.Input<String> emailAddress,

  /// First name
  final pulumi.Input<String?>? firstName,

  /// Last name
  final pulumi.Input<String?>? lastName,

  /// User principal name
  final pulumi.Input<String?>? userPrincipalName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadEmail': ?aadEmail,
      'emailAddress': emailAddress,
      'firstName': ?firstName,
      'lastName': ?lastName,
      'userPrincipalName': ?userPrincipalName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadEmail: pulumi.decodeOptionalInput(
        map['aadEmail'],
        pulumi.decodeString,
      ),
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
      userPrincipalName: pulumi.decodeOptionalInput(
        map['userPrincipalName'],
        pulumi.decodeString,
      ),
    );
  }
}
