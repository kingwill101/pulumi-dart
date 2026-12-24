// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ontap_volume_snaplock_configuration_autocommit_period.dart';
import 'ontap_volume_snaplock_configuration_retention_period.dart';

class const OntapVolumeSnaplockConfiguration({
  /// Whether to enable the audit log volume for an FSx for ONTAP SnapLock volume. The default value is `false`.
  final pulumi.Input<bool?>? auditLogVolume,

  /// Configuration object for setting the autocommit period of files in an FSx for ONTAP SnapLock volume. See `autocommitPeriod` Block for details.
  final pulumi.Input<OntapVolumeSnaplockConfigurationAutocommitPeriod?>?
  autocommitPeriod,

  /// Whether privileged delete is enabled, disabled, or permanently disabled on an FSx for ONTAP SnapLock Enterprise volume. Valid values: `DISABLED`, `ENABLED`, `PERMANENTLY_DISABLED`. The default value is `DISABLED`.
  final pulumi.Input<String?>? privilegedDelete,

  /// Retention period of an FSx for ONTAP SnapLock volume. See `retentionPeriod` Block for details.
  final pulumi.Input<OntapVolumeSnaplockConfigurationRetentionPeriod?>?
  retentionPeriod,

  /// Retention mode of an FSx for ONTAP SnapLock volume. After it is set, it can't be changed. Valid values: `COMPLIANCE`, `ENTERPRISE`.
  required final pulumi.Input<String> snaplockType,

  /// Whether to enable volume-append mode on an FSx for ONTAP SnapLock volume. The default value is `false`.
  final pulumi.Input<bool?>? volumeAppendModeEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditLogVolume': ?auditLogVolume,
      'autocommitPeriod':
          ?pulumi.Input.mapOptionalInputValue<
            OntapVolumeSnaplockConfigurationAutocommitPeriod,
            Map<String, dynamic>
          >(autocommitPeriod, (value) => value.toMap()),
      'privilegedDelete': ?privilegedDelete,
      'retentionPeriod':
          ?pulumi.Input.mapOptionalInputValue<
            OntapVolumeSnaplockConfigurationRetentionPeriod,
            Map<String, dynamic>
          >(retentionPeriod, (value) => value.toMap()),
      'snaplockType': snaplockType,
      'volumeAppendModeEnabled': ?volumeAppendModeEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditLogVolume: pulumi.decodeOptionalInput(
        map['auditLogVolume'],
        pulumi.decodeBool,
      ),
      autocommitPeriod: pulumi.decodeOptionalObjectInput(
        map['autocommitPeriod'],
        OntapVolumeSnaplockConfigurationAutocommitPeriod.fromMap,
      ),
      privilegedDelete: pulumi.decodeOptionalInput(
        map['privilegedDelete'],
        pulumi.decodeString,
      ),
      retentionPeriod: pulumi.decodeOptionalObjectInput(
        map['retentionPeriod'],
        OntapVolumeSnaplockConfigurationRetentionPeriod.fromMap,
      ),
      snaplockType: pulumi.decodeInput(
        map['snaplockType'],
        pulumi.decodeString,
      ),
      volumeAppendModeEnabled: pulumi.decodeOptionalInput(
        map['volumeAppendModeEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
