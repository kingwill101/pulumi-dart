// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_continuous_backup_config_encryption_config.dart';

class const GetClusterContinuousBackupConfig({
  /// Whether continuous backup recovery is enabled. If not set, defaults to true.
  required final pulumi.Input<bool> enabled,

  /// EncryptionConfig describes the encryption config of a cluster or a backup that is encrypted with a CMEK (customer-managed encryption key).
  required final pulumi.Input<
    List<GetClusterContinuousBackupConfigEncryptionConfig>
  >
  encryptionConfigs,

  /// The numbers of days that are eligible to restore from using PITR. To support the entire recovery window, backups and logs are retained for one day more than the recovery window.
  ///
  /// If not set, defaults to 14 days.
  required final pulumi.Input<int> recoveryWindowDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'encryptionConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterContinuousBackupConfigEncryptionConfig>,
            List<Map<String, dynamic>>
          >(
            encryptionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterContinuousBackupConfigEncryptionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recoveryWindowDays': recoveryWindowDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      encryptionConfigs: pulumi.decodeInput(
        map['encryptionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterContinuousBackupConfigEncryptionConfig.fromMap,
        ),
      ),
      recoveryWindowDays: pulumi.decodeInput(
        map['recoveryWindowDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
