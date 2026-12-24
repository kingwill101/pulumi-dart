// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_config_alloydb_v1alpha.dart';

/// ContinuousBackupConfig describes the continuous backups recovery configurations of a cluster.
class const ContinuousBackupConfigAlloydbV1alpha({
  /// Whether ContinuousBackup is enabled.
  final pulumi.Input<bool?>? enabled,

  /// The encryption config can be specified to encrypt the backups with a customer-managed encryption key (CMEK). When this field is not specified, the backup will then use default encryption scheme to protect the user data.
  final pulumi.Input<EncryptionConfigAlloydbV1alpha?>? encryptionConfig,

  /// The number of days that are eligible to restore from using PITR. To support the entire recovery window, backups and logs are retained for one day more than the recovery window. If not set, defaults to 14 days.
  final pulumi.Input<int?>? recoveryWindowDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionConfigAlloydbV1alpha,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'recoveryWindowDays': ?recoveryWindowDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        EncryptionConfigAlloydbV1alpha.fromMap,
      ),
      recoveryWindowDays: pulumi.decodeOptionalInput(
        map['recoveryWindowDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
