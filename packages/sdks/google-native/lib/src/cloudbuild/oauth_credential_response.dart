// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an OAuth token of the account that authorized the Connection, and associated metadata.
class const OAuthCredentialResponse({
  /// A SecretManager resource containing the OAuth token that authorizes the Cloud Build connection. Format: `projects/*/secrets/*/versions/*`.
  required final pulumi.Input<String> oauthTokenSecretVersion,

  /// The username associated to this token.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oauthTokenSecretVersion': oauthTokenSecretVersion,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oauthTokenSecretVersion: pulumi.decodeInput(
        map['oauthTokenSecretVersion'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
