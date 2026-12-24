// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VaultLockConfiguration resources.
class const VaultLockConfigurationState({
  /// ARN of the vault.
  final pulumi.Input<String?>? backupVaultArn,

  /// Name of the backup vault to add a lock configuration for.
  final pulumi.Input<String?>? backupVaultName,

  /// Number of days before the lock date. If omitted creates a vault lock in `governance` mode, otherwise it will create a vault lock in `compliance` mode.
  final pulumi.Input<int?>? changeableForDays,

  /// Maximum retention period that the vault retains its recovery points.
  final pulumi.Input<int?>? maxRetentionDays,

  /// Minimum retention period that the vault retains its recovery points.
  final pulumi.Input<int?>? minRetentionDays,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupVaultArn': ?backupVaultArn,
      'backupVaultName': ?backupVaultName,
      'changeableForDays': ?changeableForDays,
      'maxRetentionDays': ?maxRetentionDays,
      'minRetentionDays': ?minRetentionDays,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupVaultArn: pulumi.decodeOptionalInput(
        map['backupVaultArn'],
        pulumi.decodeString,
      ),
      backupVaultName: pulumi.decodeOptionalInput(
        map['backupVaultName'],
        pulumi.decodeString,
      ),
      changeableForDays: pulumi.decodeOptionalInput(
        map['changeableForDays'],
        pulumi.decodeInt,
      ),
      maxRetentionDays: pulumi.decodeOptionalInput(
        map['maxRetentionDays'],
        pulumi.decodeInt,
      ),
      minRetentionDays: pulumi.decodeOptionalInput(
        map['minRetentionDays'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
