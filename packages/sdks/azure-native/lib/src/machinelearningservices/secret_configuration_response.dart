// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Secret Configuration definition.
class const SecretConfigurationResponse({
  /// Secret Uri.
  /// Sample Uri : https://myvault.vault.azure.net/secrets/mysecretname/secretversion
  final pulumi.Input<String?>? uri,

  /// Name of secret in workspace key vault.
  final pulumi.Input<String?>? workspaceSecretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'uri': ?uri,
      'workspaceSecretName': ?workspaceSecretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
      workspaceSecretName: pulumi.decodeOptionalInput(
        map['workspaceSecretName'],
        pulumi.decodeString,
      ),
    );
  }
}
