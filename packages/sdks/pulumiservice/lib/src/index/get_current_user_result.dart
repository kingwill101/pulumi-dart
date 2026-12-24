// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCurrentUser.
class const GetCurrentUserResult({
  /// URL of the user's avatar image.
  final String? avatarUrl,

  /// The user's email address.
  final String? email,

  /// The user's display name.
  final String? name,

  /// The user's Pulumi Cloud username.
  final String? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avatarUrl': ?avatarUrl,
      'email': ?email,
      'name': ?name,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avatarUrl: pulumi.decodeOptional(map['avatarUrl'], pulumi.decodeString),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      username: pulumi.decodeOptional(map['username'], pulumi.decodeString),
    );
  }
}
