// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_remote_repository_config_upstream_credentials_username_password_credentials.dart';

class const RepositoryRemoteRepositoryConfigUpstreamCredentials({
  /// Use username and password to access the remote repository.
  /// Structure is documented below.
  final pulumi.Input<
    RepositoryRemoteRepositoryConfigUpstreamCredentialsUsernamePasswordCredentials?
  >?
  usernamePasswordCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'usernamePasswordCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryRemoteRepositoryConfigUpstreamCredentialsUsernamePasswordCredentials,
            Map<String, dynamic>
          >(usernamePasswordCredentials, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      usernamePasswordCredentials: pulumi.decodeOptionalObjectInput(
        map['usernamePasswordCredentials'],
        RepositoryRemoteRepositoryConfigUpstreamCredentialsUsernamePasswordCredentials
            .fromMap,
      ),
    );
  }
}
