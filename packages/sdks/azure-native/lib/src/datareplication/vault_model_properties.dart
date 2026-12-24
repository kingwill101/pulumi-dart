// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Vault properties.
class const VaultModelProperties({
  /// Gets or sets the type of vault.
  final pulumi.Input<dynamic>? vaultType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vaultType': ?vaultType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vaultType: pulumi.decodeOptionalInput(map['vaultType'], (value) => value),
    );
  }
}
