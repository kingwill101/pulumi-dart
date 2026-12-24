// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Elastic Volume Backup Properties
class const ElasticVolumeBackupPropertiesResponse({
  /// ResourceId used to identify Elastic Backup Policy
  final pulumi.Input<String?>? elasticBackupPolicyResourceId,

  /// ResourceId used to identify Elastic Backup Vault
  final pulumi.Input<String?>? elasticBackupVaultResourceId,

  /// The property to decide policy is enforced or not on the volume
  final pulumi.Input<String?>? policyEnforcement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticBackupPolicyResourceId': ?elasticBackupPolicyResourceId,
      'elasticBackupVaultResourceId': ?elasticBackupVaultResourceId,
      'policyEnforcement': ?policyEnforcement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticBackupPolicyResourceId: pulumi.decodeOptionalInput(
        map['elasticBackupPolicyResourceId'],
        pulumi.decodeString,
      ),
      elasticBackupVaultResourceId: pulumi.decodeOptionalInput(
        map['elasticBackupVaultResourceId'],
        pulumi.decodeString,
      ),
      policyEnforcement: pulumi.decodeOptionalInput(
        map['policyEnforcement'],
        pulumi.decodeString,
      ),
    );
  }
}
