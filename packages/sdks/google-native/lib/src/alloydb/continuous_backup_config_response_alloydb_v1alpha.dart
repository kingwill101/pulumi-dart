// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_config_response_alloydb_v1alpha.dart';

/// ContinuousBackupConfig describes the continuous backups recovery configurations of a cluster.
class const ContinuousBackupConfigResponseAlloydbV1alpha({
  /// Whether ContinuousBackup is enabled.
  required final pulumi.Input<bool> enabled,

  /// The encryption config can be specified to encrypt the backups with a customer-managed encryption key (CMEK). When this field is not specified, the backup will then use default encryption scheme to protect the user data.
  required final pulumi.Input<EncryptionConfigResponseAlloydbV1alpha>
  encryptionConfig,

  /// The number of days that are eligible to restore from using PITR. To support the entire recovery window, backups and logs are retained for one day more than the recovery window. If not set, defaults to 14 days.
  required final pulumi.Input<int> recoveryWindowDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'encryptionConfig':
          pulumi.Input.mapInputValue<
            EncryptionConfigResponseAlloydbV1alpha,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'recoveryWindowDays': recoveryWindowDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      encryptionConfig: pulumi.decodeObjectInput(
        map['encryptionConfig'],
        EncryptionConfigResponseAlloydbV1alpha.fromMap,
      ),
      recoveryWindowDays: pulumi.decodeInput(
        map['recoveryWindowDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
