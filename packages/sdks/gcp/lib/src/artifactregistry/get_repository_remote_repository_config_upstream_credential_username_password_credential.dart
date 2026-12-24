// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRepositoryRemoteRepositoryConfigUpstreamCredentialUsernamePasswordCredential({
  /// The Secret Manager key version that holds the password to access the
  /// remote repository. Must be in the format of
  /// 'projects/{project}/secrets/{secret}/versions/{version}'.
  required final pulumi.Input<String> passwordSecretVersion,

  /// The username to access the remote repository.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passwordSecretVersion': passwordSecretVersion,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwordSecretVersion: pulumi.decodeInput(
        map['passwordSecretVersion'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
