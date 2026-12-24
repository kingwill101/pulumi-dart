// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The access token represents the authorization of a specific application to access specific parts of a user’s data.
class const GoogleCloudIntegrationsV1alphaAccessToken({
  /// The access token encapsulating the security identity of a process or thread.
  final pulumi.Input<String?>? accessToken,

  /// The approximate time until the access token retrieved is valid.
  required final pulumi.Input<String> accessTokenExpireTime,

  /// If the access token will expire, use the refresh token to obtain another access token.
  final pulumi.Input<String?>? refreshToken,

  /// The approximate time until the refresh token retrieved is valid.
  final pulumi.Input<String?>? refreshTokenExpireTime,

  /// Only support "bearer" token in v1 as bearer token is the predominant type used with OAuth 2.0.
  final pulumi.Input<String?>? tokenType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'accessTokenExpireTime': accessTokenExpireTime,
      'refreshToken': ?refreshToken,
      'refreshTokenExpireTime': ?refreshTokenExpireTime,
      'tokenType': ?tokenType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        pulumi.decodeString,
      ),
      accessTokenExpireTime: pulumi.decodeInput(
        map['accessTokenExpireTime'],
        pulumi.decodeString,
      ),
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        pulumi.decodeString,
      ),
      refreshTokenExpireTime: pulumi.decodeOptionalInput(
        map['refreshTokenExpireTime'],
        pulumi.decodeString,
      ),
      tokenType: pulumi.decodeOptionalInput(
        map['tokenType'],
        pulumi.decodeString,
      ),
    );
  }
}
