// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getClientOpenIdUserInfo.
class const GetClientOpenIdUserInfoResult({
  /// The email of the account used by the provider to authenticate with GCP.
  final String? email,
  final String? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': ?email, 'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
    );
  }
}
