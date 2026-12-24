// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SourceControlSecurity({
  /// The refresh token of specified rpeo.
  final pulumi.Input<String?>? refreshToken,

  /// The access token of specified repo.
  required final pulumi.Input<String> token,

  /// Specify the token type, possible values are `PersonalAccessToken` and `Oauth`.
  required final pulumi.Input<String> tokenType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'refreshToken': ?refreshToken,
      'token': token,
      'tokenType': tokenType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        pulumi.decodeString,
      ),
      token: pulumi.decodeInput(map['token'], pulumi.decodeString),
      tokenType: pulumi.decodeInput(map['tokenType'], pulumi.decodeString),
    );
  }
}
