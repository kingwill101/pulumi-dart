// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getClientToken.
class const GetClientTokenResult({
  /// The OAuth2 access token used by the client to authenticate against the Google Cloud API.
  final String? accessToken,

  /// Expiry is the optional expiration time of the access token. If zero, TokenSource implementations will reuse the same token forever and RefreshToken or equivalent mechanisms for that TokenSource will not be used.
  final String? expiry,

  /// RefreshToken is a token that's used by the application (as opposed to the user) to refresh the access token if it expires.
  final String? refreshToken,

  /// The type of auth token. Possible types are "Bearer", "MAC", "Basic".
  final String? tokenType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'expiry': ?expiry,
      'refreshToken': ?refreshToken,
      'tokenType': ?tokenType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptional(
        map['accessToken'],
        pulumi.decodeString,
      ),
      expiry: pulumi.decodeOptional(map['expiry'], pulumi.decodeString),
      refreshToken: pulumi.decodeOptional(
        map['refreshToken'],
        pulumi.decodeString,
      ),
      tokenType: pulumi.decodeOptional(map['tokenType'], pulumi.decodeString),
    );
  }
}
