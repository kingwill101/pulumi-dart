// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobRegistry({
  /// A Managed Identity to use to authenticate with Azure Container Registry.
  final pulumi.Input<String?>? identity,

  /// The name of the Secret that contains the registry login password.
  final pulumi.Input<String?>? passwordSecretName,

  /// The URL of the Azure Container Registry server.
  required final pulumi.Input<String> server,

  /// The username to use to authenticate with Azure Container Registry.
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
