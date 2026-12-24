// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domain_auto_tune_option_maintenance_schedule.dart';

class const GetDomainAutoTuneOption({
  /// Auto-Tune desired state for the domain.
  required final pulumi.Input<String> desiredState,

  /// List of the nested configurations for the Auto-Tune maintenance windows of the domain.
  required final pulumi.Input<List<GetDomainAutoTuneOptionMaintenanceSchedule>>
  maintenanceSchedules,

  /// Whether the domain is set to roll back to default Auto-Tune settings when disabling Auto-Tune.
  required final pulumi.Input<String> rollbackOnDisable,

  /// Whether to schedule Auto-Tune optimizations that require blue/green deployments during the domain's configured daily off-peak window.
  required final pulumi.Input<bool> useOffPeakWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desiredState': desiredState,
      'maintenanceSchedules':
          pulumi.Input.mapInputValue<
            List<GetDomainAutoTuneOptionMaintenanceSchedule>,
            List<Map<String, dynamic>>
          >(
            maintenanceSchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetDomainAutoTuneOptionMaintenanceSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rollbackOnDisable': rollbackOnDisable,
      'useOffPeakWindow': useOffPeakWindow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredState: pulumi.decodeInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
      maintenanceSchedules: pulumi.decodeInput(
        map['maintenanceSchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainAutoTuneOptionMaintenanceSchedule.fromMap,
        ),
      ),
      rollbackOnDisable: pulumi.decodeInput(
        map['rollbackOnDisable'],
        pulumi.decodeString,
      ),
      useOffPeakWindow: pulumi.decodeInput(
        map['useOffPeakWindow'],
        pulumi.decodeBool,
      ),
    );
  }
}
