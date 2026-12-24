import 'package:pulumi/pulumi.dart' as pulumi;

/// Elastic Backup Vault properties
class const ElasticBackupVaultPropertiesResponse({
  /// Azure lifecycle management.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'provisioningState': provisioningState};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
