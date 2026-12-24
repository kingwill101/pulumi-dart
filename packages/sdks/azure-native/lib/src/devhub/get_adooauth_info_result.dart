// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getADOOAuthInfo.
class const GetADOOAuthInfoResult({
  /// URL used to authorize ADO app using Entra ID
  final String? authURL,

  /// OAuth token used to make calls to ADO APIs
  final String? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'authURL': ?authURL, 'token': ?token};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authURL: pulumi.decodeOptional(map['authURL'], pulumi.decodeString),
      token: pulumi.decodeOptional(map['token'], pulumi.decodeString),
    );
  }
}
