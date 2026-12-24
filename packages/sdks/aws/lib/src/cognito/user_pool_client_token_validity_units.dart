// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolClientTokenValidityUnits({
  /// Time unit in for the value in `accessTokenValidity`, defaults to `hours`.
  final pulumi.Input<String?>? accessToken,

  /// Time unit in for the value in `idTokenValidity`, defaults to `hours`.
  final pulumi.Input<String?>? idToken,

  /// Time unit in for the value in `refreshTokenValidity`, defaults to `days`.
  final pulumi.Input<String?>? refreshToken,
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
        pulumi.decodeString,
      ),
      idToken: pulumi.decodeOptionalInput(map['idToken'], pulumi.decodeString),
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        pulumi.decodeString,
      ),
    );
  }
}
