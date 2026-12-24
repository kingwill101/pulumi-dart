// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNsxCredentials.
class const GetNsxCredentialsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? parent,

  /// The password of the NSX Credential.
  final String? password,

  /// The username of the NSX Credential.
  final String? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'parent': ?parent,
      'password': ?password,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      password: pulumi.decodeOptional(map['password'], pulumi.decodeString),
      username: pulumi.decodeOptional(map['username'], pulumi.decodeString),
    );
  }
}
