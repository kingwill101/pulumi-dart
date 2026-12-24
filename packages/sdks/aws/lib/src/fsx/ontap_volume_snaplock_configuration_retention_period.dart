// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ontap_volume_snaplock_configuration_retention_period_default_retention.dart';
import 'ontap_volume_snaplock_configuration_retention_period_maximum_retention.dart';
import 'ontap_volume_snaplock_configuration_retention_period_minimum_retention.dart';

class const OntapVolumeSnaplockConfigurationRetentionPeriod({
  /// Retention period assigned to a write once, read many (WORM) file by default if an explicit retention period is not set for an FSx for ONTAP SnapLock volume. The default retention period must be greater than or equal to the minimum retention period and less than or equal to the maximum retention period. See `defaultRetention` Block for details.
  final pulumi.Input<
    OntapVolumeSnaplockConfigurationRetentionPeriodDefaultRetention?
  >?
  defaultRetention,

  /// Longest retention period that can be assigned to a WORM file on an FSx for ONTAP SnapLock volume. See `maximumRetention` Block for details.
  final pulumi.Input<
    OntapVolumeSnaplockConfigurationRetentionPeriodMaximumRetention?
  >?
  maximumRetention,

  /// Shortest retention period that can be assigned to a WORM file on an FSx for ONTAP SnapLock volume. See `minimumRetention` Block for details.
  final pulumi.Input<
    OntapVolumeSnaplockConfigurationRetentionPeriodMinimumRetention?
  >?
  minimumRetention,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultRetention':
          ?pulumi.Input.mapOptionalInputValue<
            OntapVolumeSnaplockConfigurationRetentionPeriodDefaultRetention,
            Map<String, dynamic>
          >(defaultRetention, (value) => value.toMap()),
      'maximumRetention':
          ?pulumi.Input.mapOptionalInputValue<
            OntapVolumeSnaplockConfigurationRetentionPeriodMaximumRetention,
            Map<String, dynamic>
          >(maximumRetention, (value) => value.toMap()),
      'minimumRetention':
          ?pulumi.Input.mapOptionalInputValue<
            OntapVolumeSnaplockConfigurationRetentionPeriodMinimumRetention,
            Map<String, dynamic>
          >(minimumRetention, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultRetention: pulumi.decodeOptionalObjectInput(
        map['defaultRetention'],
        OntapVolumeSnaplockConfigurationRetentionPeriodDefaultRetention.fromMap,
      ),
      maximumRetention: pulumi.decodeOptionalObjectInput(
        map['maximumRetention'],
        OntapVolumeSnaplockConfigurationRetentionPeriodMaximumRetention.fromMap,
      ),
      minimumRetention: pulumi.decodeOptionalObjectInput(
        map['minimumRetention'],
        OntapVolumeSnaplockConfigurationRetentionPeriodMinimumRetention.fromMap,
      ),
    );
  }
}
