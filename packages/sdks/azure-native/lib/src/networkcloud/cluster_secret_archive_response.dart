// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class ClusterSecretArchiveResponse {
  /// The resource ID of the key vault to archive the secrets of the cluster.
  final pulumi.Input<String> keyVaultId;

  /// The indicator if the specified key vault should be used to archive the secrets of the cluster.
  final pulumi.Input<String?>? useKeyVault;

  /// Creates a new [ClusterSecretArchiveResponse].
  /// [keyVaultId] The resource ID of the key vault to archive the secrets of the cluster.
  /// [useKeyVault] The indicator if the specified key vault should be used to archive the secrets of the cluster.
  new({required this.keyVaultId, pulumi.Input<String?>? useKeyVault})
    : useKeyVault = useKeyVault ?? pulumi.Input.fromValue('False');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultId': keyVaultId,
      'useKeyVault': ?useKeyVault,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      useKeyVault: pulumi.decodeOptionalInput(
        map['useKeyVault'],
        pulumi.decodeString,
      ),
    );
  }
}
