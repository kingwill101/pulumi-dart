// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'username_password_credentials_response.dart';

/// The credentials to access the remote repository.
class const UpstreamCredentialsResponse({
  /// Use username and password to access the remote repository.
  required final pulumi.Input<UsernamePasswordCredentialsResponse>
  usernamePasswordCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'usernamePasswordCredentials':
          pulumi.Input.mapInputValue<
            UsernamePasswordCredentialsResponse,
            Map<String, dynamic>
          >(usernamePasswordCredentials, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      usernamePasswordCredentials: pulumi.decodeObjectInput(
        map['usernamePasswordCredentials'],
        UsernamePasswordCredentialsResponse.fromMap,
      ),
    );
  }
}
