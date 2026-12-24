// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppRegistry({
  /// Resource ID for the User Assigned Managed identity to use when pulling from the Container Registry.
  ///
  /// &gt; **Note:** The Resource ID must be of a User Assigned Managed identity defined in an `identity` block.
  final pulumi.Input<String?>? identity,

  /// The name of the Secret Reference containing the password value for this user on the Container Registry, `username` must also be supplied.
  final pulumi.Input<String?>? passwordSecretName,

  /// The hostname for the Container Registry.
  ///
  /// The authentication details must also be supplied, `identity` and `username`/`passwordSecretName` are mutually exclusive.
  required final pulumi.Input<String> server,

  /// The username to use for this Container Registry, `passwordSecretName` must also be supplied..
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity': ?identity,
      'passwordSecretName': ?passwordSecretName,
      'server': server,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      passwordSecretName: pulumi.decodeOptionalInput(
        map['passwordSecretName'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
