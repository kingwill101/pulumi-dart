// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedUserPoolClientTokenValidityUnits({
  /// Time unit for the value in `accessTokenValidity` and defaults to `hours`.
  final pulumi.Input<String?>? accessToken,

  /// Time unit for the value in `idTokenValidity`, and it defaults to `hours`.
  final pulumi.Input<String?>? idToken,

  /// Time unit for the value in `refreshTokenValidity` and defaults to `days`.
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
