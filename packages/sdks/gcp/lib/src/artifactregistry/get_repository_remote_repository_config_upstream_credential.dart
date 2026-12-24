// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_repository_remote_repository_config_upstream_credential_username_password_credential.dart';

class const GetRepositoryRemoteRepositoryConfigUpstreamCredential({
  /// Use username and password to access the remote repository.
  required final pulumi.Input<
    List<
      GetRepositoryRemoteRepositoryConfigUpstreamCredentialUsernamePasswordCredential
    >
  >
  usernamePasswordCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'usernamePasswordCredentials':
          pulumi.Input.mapInputValue<
            List<
              GetRepositoryRemoteRepositoryConfigUpstreamCredentialUsernamePasswordCredential
            >,
            List<Map<String, dynamic>>
          >(
            usernamePasswordCredentials,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryRemoteRepositoryConfigUpstreamCredentialUsernamePasswordCredential,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      usernamePasswordCredentials: pulumi.decodeInput(
        map['usernamePasswordCredentials'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryRemoteRepositoryConfigUpstreamCredentialUsernamePasswordCredential
              .fromMap,
        ),
      ),
    );
  }
}
