// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'synchronization_job_schedule.dart';

/// Input properties used for looking up and filtering SynchronizationJob resources.
class const SynchronizationJobState({
  /// Whether the provisioning job is enabled. Default state is `true`.
  final pulumi.Input<bool?>? enabled,

  /// A `schedule` list as documented below.
  final pulumi.Input<List<SynchronizationJobSchedule>?>? schedules,

  /// The ID of the service principal for which this synchronization job should be created. Changing this field forces a new resource to be created.
  final pulumi.Input<String?>? servicePrincipalId,

  /// Identifier of the synchronization template this job is based on.
  final pulumi.Input<String?>? templateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'schedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SynchronizationJobSchedule>,
            List<Map<String, dynamic>>
          >(
            schedules,
            (value) =>
                pulumi.Input.encodeList<
                  SynchronizationJobSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'servicePrincipalId': ?servicePrincipalId,
      'templateId': ?templateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      schedules: pulumi.decodeOptionalInput(
        map['schedules'],
        (value) =>
            pulumi.decodeObjectList(value, SynchronizationJobSchedule.fromMap),
      ),
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        pulumi.decodeString,
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
    );
  }
}
