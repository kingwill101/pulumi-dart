// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigBlockingFunctionsForwardInboundCredentials({
  /// Whether to pass the user's OAuth identity provider's access token.
  final pulumi.Input<bool?>? accessToken,

  /// Whether to pass the user's OIDC identity provider's ID token.
  final pulumi.Input<bool?>? idToken,

  /// Whether to pass the user's OAuth identity provider's refresh token.
  final pulumi.Input<bool?>? refreshToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'idToken': ?idToken,
      'refreshToken': ?refreshToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        pulumi.decodeBool,
      ),
      idToken: pulumi.decodeOptionalInput(map['idToken'], pulumi.decodeBool),
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        pulumi.decodeBool,
      ),
    );
  }
}
