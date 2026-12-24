// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logically_air_gapped_vault_timeouts.dart';

/// {@template pulumi_backup_logically_air_gapped_vault_logically_air_gapped_vault_args_doc}
/// The set of arguments for LogicallyAirGappedVault.
/// {@endtemplate}
/// {@macro pulumi_backup_logically_air_gapped_vault_logically_air_gapped_vault_args_doc}
class const LogicallyAirGappedVaultArgs({
  /// AWS KMS key identifier (ARN) used to encrypt the backups in the logically air-gapped vault.
  final pulumi.Input<String?>? encryptionKeyArn,

  /// Maximum retention period that the Logically Air Gapped Backup Vault retains recovery points.
  required final pulumi.Input<int> maxRetentionDays,

  /// Minimum retention period that the Logically Air Gapped Backup Vault retains recovery points.
  required final pulumi.Input<int> minRetentionDays,

  /// Name of the Logically Air Gapped Backup Vault to create.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Metadata that you can assign to help organize the resources that you create. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<LogicallyAirGappedVaultTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionKeyArn': ?encryptionKeyArn,
      'maxRetentionDays': maxRetentionDays,
      'minRetentionDays': minRetentionDays,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            LogicallyAirGappedVaultTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionKeyArn: pulumi.decodeOptionalInput(
        map['encryptionKeyArn'],
        pulumi.decodeString,
      ),
      maxRetentionDays: pulumi.decodeInput(
        map['maxRetentionDays'],
        pulumi.decodeInt,
      ),
      minRetentionDays: pulumi.decodeInput(
        map['minRetentionDays'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        LogicallyAirGappedVaultTimeouts.fromMap,
      ),
    );
  }
}
