// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a personal access token that authorized the Connection, and associated metadata.
class const UserCredential({
  /// A SecretManager resource containing the user token that authorizes the Cloud Build connection. Format: `projects/*/secrets/*/versions/*`.
  required final pulumi.Input<String> userTokenSecretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'userTokenSecretVersion': userTokenSecretVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userTokenSecretVersion: pulumi.decodeInput(
        map['userTokenSecretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
