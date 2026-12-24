// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_auto_tune_options_maintenance_schedule.dart';

class const DomainAutoTuneOptions({
  /// Auto-Tune desired state for the domain. Valid values: `ENABLED` or `DISABLED`.
  required final pulumi.Input<String> desiredState,

  /// Configuration block for Auto-Tune maintenance windows. Required if `rollbackOnDisable` is set to `DEFAULT_ROLLBACK`. Can be specified multiple times for each maintenance window. Detailed below.
  ///
  /// **NOTE:** Maintenance windows are deprecated and have been replaced with [off-peak windows](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/off-peak.html). Consequently, `maintenanceSchedule` configuration blocks cannot be specified when `useOffPeakWindow` is set to `true`.
  final pulumi.Input<List<DomainAutoTuneOptionsMaintenanceSchedule>?>?
  maintenanceSchedules,

  /// Whether to roll back to default Auto-Tune settings when disabling Auto-Tune. Valid values: `DEFAULT_ROLLBACK` or `NO_ROLLBACK`.
  final pulumi.Input<String?>? rollbackOnDisable,

  /// Whether to schedule Auto-Tune optimizations that require blue/green deployments during the domain's configured daily off-peak window. Defaults to `false`.
  final pulumi.Input<bool?>? useOffPeakWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desiredState': desiredState,
      'maintenanceSchedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainAutoTuneOptionsMaintenanceSchedule>,
            List<Map<String, dynamic>>
          >(
            maintenanceSchedules,
            (value) =>
                pulumi.Input.encodeList<
                  DomainAutoTuneOptionsMaintenanceSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rollbackOnDisable': ?rollbackOnDisable,
      'useOffPeakWindow': ?useOffPeakWindow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredState: pulumi.decodeInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
      maintenanceSchedules: pulumi.decodeOptionalInput(
        map['maintenanceSchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainAutoTuneOptionsMaintenanceSchedule.fromMap,
        ),
      ),
      rollbackOnDisable: pulumi.decodeOptionalInput(
        map['rollbackOnDisable'],
        pulumi.decodeString,
      ),
      useOffPeakWindow: pulumi.decodeOptionalInput(
        map['useOffPeakWindow'],
        pulumi.decodeBool,
      ),
    );
  }
}
