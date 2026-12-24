// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Vault retention policy for AzureFileShare
class const VaultRetentionPolicyResponse({
  required final pulumi.Input<int> snapshotRetentionInDays,

  /// Base class for retention policy.
  required final pulumi.Input<dynamic> vaultRetention,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'snapshotRetentionInDays': snapshotRetentionInDays,
      'vaultRetention': vaultRetention,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snapshotRetentionInDays: pulumi.decodeInput(
        map['snapshotRetentionInDays'],
        pulumi.decodeInt,
      ),
      vaultRetention: pulumi.decodeInput(
        map['vaultRetention'],
        (value) => value,
      ),
    );
  }
}
