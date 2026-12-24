// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'username_password_credentials.dart';

/// The credentials to access the remote repository.
class const UpstreamCredentials({
  /// Use username and password to access the remote repository.
  final pulumi.Input<UsernamePasswordCredentials?>? usernamePasswordCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'usernamePasswordCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            UsernamePasswordCredentials,
            Map<String, dynamic>
          >(usernamePasswordCredentials, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      usernamePasswordCredentials: pulumi.decodeOptionalObjectInput(
        map['usernamePasswordCredentials'],
        UsernamePasswordCredentials.fromMap,
      ),
    );
  }
}
