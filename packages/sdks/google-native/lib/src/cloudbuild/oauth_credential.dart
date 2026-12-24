// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an OAuth token of the account that authorized the Connection, and associated metadata.
class const OAuthCredential({
  /// A SecretManager resource containing the OAuth token that authorizes the Cloud Build connection. Format: `projects/*/secrets/*/versions/*`.
  final pulumi.Input<String?>? oauthTokenSecretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oauthTokenSecretVersion': ?oauthTokenSecretVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oauthTokenSecretVersion: pulumi.decodeOptionalInput(
        map['oauthTokenSecretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
