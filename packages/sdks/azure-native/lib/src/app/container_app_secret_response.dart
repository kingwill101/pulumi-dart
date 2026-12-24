// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Container App Secret.
class const ContainerAppSecretResponse({
  /// Resource ID of a managed identity to authenticate with Azure Key Vault, or System to use a system-assigned identity.
  required final pulumi.Input<String> identity,

  /// Azure Key Vault URL pointing to the secret referenced by the container app.
  required final pulumi.Input<String> keyVaultUrl,

  /// Secret Name.
  required final pulumi.Input<String> name,

  /// Secret Value.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity': identity,
      'keyVaultUrl': keyVaultUrl,
      'name': name,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeInput(map['identity'], pulumi.decodeString),
      keyVaultUrl: pulumi.decodeInput(map['keyVaultUrl'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
