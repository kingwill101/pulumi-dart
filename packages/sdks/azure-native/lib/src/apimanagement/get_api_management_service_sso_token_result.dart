// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApiManagementServiceSsoToken.
class const GetApiManagementServiceSsoTokenResult({
  /// Redirect URL to the Publisher Portal containing the SSO token.
  final String? redirectUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'redirectUri': ?redirectUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      redirectUri: pulumi.decodeOptional(
        map['redirectUri'],
        pulumi.decodeString,
      ),
    );
  }
}
