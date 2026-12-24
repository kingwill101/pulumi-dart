// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppRegistry({
  /// Resource ID for the User Assigned Managed identity to use when pulling from the Container Registry.
  required final pulumi.Input<String> identity,

  /// The name of the Secret Reference containing the password value for the user on the Container Registry.
  required final pulumi.Input<String> passwordSecretName,

  /// The hostname for the Container Registry.
  required final pulumi.Input<String> server,

  /// The username used for this Container Registry.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity': identity,
      'passwordSecretName': passwordSecretName,
      'server': server,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeInput(map['identity'], pulumi.decodeString),
      passwordSecretName: pulumi.decodeInput(
        map['passwordSecretName'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
