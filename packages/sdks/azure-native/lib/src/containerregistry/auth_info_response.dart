// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The authorization properties for accessing the source code repository.
class const AuthInfoResponse({
  /// Time in seconds that the token remains valid
  final pulumi.Input<int?>? expiresIn,

  /// The refresh token used to refresh the access token.
  final pulumi.Input<String?>? refreshToken,

  /// The scope of the access token.
  final pulumi.Input<String?>? scope,

  /// The access token used to access the source control provider.
  required final pulumi.Input<String> token,

  /// The type of Auth token.
  required final pulumi.Input<String> tokenType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expiresIn': ?expiresIn,
      'refreshToken': ?refreshToken,
      'scope': ?scope,
      'token': token,
      'tokenType': tokenType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiresIn: pulumi.decodeOptionalInput(map['expiresIn'], pulumi.decodeInt),
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      token: pulumi.decodeInput(map['token'], pulumi.decodeString),
      tokenType: pulumi.decodeInput(map['tokenType'], pulumi.decodeString),
    );
  }
}
