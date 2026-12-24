// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// KeyVault credentials properties. NOTE - Future this will be ENUM.
class const KeyVaultCredentialsPropertiesResponse({
  /// KeyVault service principal local secret name.
  required final pulumi.Input<String> servicePrincipalLocalSecretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'servicePrincipalLocalSecretName': servicePrincipalLocalSecretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      servicePrincipalLocalSecretName: pulumi.decodeInput(
        map['servicePrincipalLocalSecretName'],
        pulumi.decodeString,
      ),
    );
  }
}
