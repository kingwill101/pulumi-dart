// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message storing info about the first admin user. Next ID: 3
class const AdminUser({
  /// Optional. Last/family name of the first admin user.
  final pulumi.Input<String?>? familyName,

  /// Optional. First/given name of the first admin user.
  final pulumi.Input<String?>? givenName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'familyName': ?familyName,
      'givenName': ?givenName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      familyName: pulumi.decodeOptionalInput(
        map['familyName'],
        pulumi.decodeString,
      ),
      givenName: pulumi.decodeOptionalInput(
        map['givenName'],
        pulumi.decodeString,
      ),
    );
  }
}
