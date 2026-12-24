// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_create_notebook_execution_job_request_notebook_execution_job_custom_environment_spec_machine_spec.dart';
import 'schedule_create_notebook_execution_job_request_notebook_execution_job_custom_environment_spec_network_spec.dart';
import 'schedule_create_notebook_execution_job_request_notebook_execution_job_custom_environment_spec_persistent_disk_spec.dart';

class const ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobCustomEnvironmentSpec({
  /// Specification of a single machine.
  /// Structure is documented below.
  final pulumi.Input<
    ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobCustomEnvironmentSpecMachineSpec?
  >?
  machineSpec,

  /// Network spec.
  /// Structure is documented below.
  final pulumi.Input<
    ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobCustomEnvironmentSpecNetworkSpec?
  >?
  networkSpec,

  /// Represents the spec of persistent disk options.
  /// Structure is documented below.
  final pulumi.Input<
    ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobCustomEnvironmentSpecPersistentDiskSpec?
  >?
  persistentDiskSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'machineSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobCustomEnvironmentSpecMachineSpec,
            Map<String, dynamic>
          >(machineSpec, (value) => value.toMap()),
      'networkSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobCustomEnvironmentSpecNetworkSpec,
            Map<String, dynamic>
          >(networkSpec, (value) => value.toMap()),
      'persistentDiskSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobCustomEnvironmentSpecPersistentDiskSpec,
            Map<String, dynamic>
          >(persistentDiskSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      machineSpec: pulumi.decodeOptionalObjectInput(
        map['machineSpec'],
        ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobCustomEnvironmentSpecMachineSpec
            .fromMap,
      ),
      networkSpec: pulumi.decodeOptionalObjectInput(
        map['networkSpec'],
        ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobCustomEnvironmentSpecNetworkSpec
            .fromMap,
      ),
      persistentDiskSpec: pulumi.decodeOptionalObjectInput(
        map['persistentDiskSpec'],
        ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobCustomEnvironmentSpecPersistentDiskSpec
            .fromMap,
      ),
    );
  }
}
