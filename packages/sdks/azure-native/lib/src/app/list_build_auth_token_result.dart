// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listBuildAuthToken.
class const ListBuildAuthTokenResult({
  /// Token expiration date.
  final String? expires,

  /// Authentication token.
  final String? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expires': ?expires, 'token': ?token};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expires: pulumi.decodeOptional(map['expires'], pulumi.decodeString),
      token: pulumi.decodeOptional(map['token'], pulumi.decodeString),
    );
  }
}
