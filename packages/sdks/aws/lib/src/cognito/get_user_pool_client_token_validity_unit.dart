// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserPoolClientTokenValidityUnit({
  /// (Optional) Time unit in for the value in `accessTokenValidity`, defaults to `hours`.
  required final pulumi.Input<String> accessToken,

  /// (Optional) Time unit in for the value in `idTokenValidity`, defaults to `hours`.
  required final pulumi.Input<String> idToken,

  /// (Optional) Time unit in for the value in `refreshTokenValidity`, defaults to `days`.
  required final pulumi.Input<String> refreshToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': accessToken,
      'idToken': idToken,
      'refreshToken': refreshToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeInput(map['accessToken'], pulumi.decodeString),
      idToken: pulumi.decodeInput(map['idToken'], pulumi.decodeString),
      refreshToken: pulumi.decodeInput(
        map['refreshToken'],
        pulumi.decodeString,
      ),
    );
  }
}
