// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAuthorizationLoginLinkPost.
class const GetAuthorizationLoginLinkPostResult({
  /// The login link
  final String? loginLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'loginLink': ?loginLink};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loginLink: pulumi.decodeOptional(map['loginLink'], pulumi.decodeString),
    );
  }
}
