// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SourceControlSecurityTokenProperties({
  /// The access token.
  final pulumi.Input<String?>? accessToken,

  /// The refresh token.
  final pulumi.Input<String?>? refreshToken,

  /// The token type. Must be either PersonalAccessToken or Oauth.
  final pulumi.Input<dynamic>? tokenType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'refreshToken': ?refreshToken,
      'tokenType': ?tokenType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        pulumi.decodeString,
      ),
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        pulumi.decodeString,
      ),
      tokenType: pulumi.decodeOptionalInput(map['tokenType'], (value) => value),
    );
  }
}
