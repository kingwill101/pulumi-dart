// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionGithubConfigAuthorizerCredential({
  /// Required. A SecretManager resource containing the OAuth token that authorizes
  /// the connection. Format: `projects/*/secrets/*/versions/*`.
  required final pulumi.Input<String> oauthTokenSecretVersion,

  /// (Output)
  /// Output only. The username associated with this token.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oauthTokenSecretVersion': oauthTokenSecretVersion,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oauthTokenSecretVersion: pulumi.decodeInput(
        map['oauthTokenSecretVersion'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
