// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Vault properties.
class const VaultModelPropertiesResponse({
  /// Gets or sets the provisioning state of the vault.
  required final pulumi.Input<String> provisioningState,

  /// Gets or sets the service resource Id.
  required final pulumi.Input<String> serviceResourceId,

  /// Gets or sets the type of vault.
  final pulumi.Input<String?>? vaultType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'serviceResourceId': serviceResourceId,
      'vaultType': ?vaultType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceResourceId: pulumi.decodeInput(
        map['serviceResourceId'],
        pulumi.decodeString,
      ),
      vaultType: pulumi.decodeOptionalInput(
        map['vaultType'],
        pulumi.decodeString,
      ),
    );
  }
}
