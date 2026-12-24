// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_auto_tune_options_maintenance_schedule.dart';

class const DomainAutoTuneOptions({
  /// The Auto-Tune desired state for the domain. Valid values: `ENABLED` or `DISABLED`.
  required final pulumi.Input<String> desiredState,

  /// Configuration block for Auto-Tune maintenance windows. Can be specified multiple times for each maintenance window. Detailed below.
  final pulumi.Input<List<DomainAutoTuneOptionsMaintenanceSchedule>?>?
  maintenanceSchedules,

  /// Whether to roll back to default Auto-Tune settings when disabling Auto-Tune. Valid values: `DEFAULT_ROLLBACK` or `NO_ROLLBACK`.
  final pulumi.Input<String?>? rollbackOnDisable,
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
    );
  }
}
