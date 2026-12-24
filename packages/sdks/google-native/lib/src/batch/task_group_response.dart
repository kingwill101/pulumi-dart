// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_response.dart';
import 'task_spec_response.dart';

/// A TaskGroup defines one or more Tasks that all share the same TaskSpec.
class const TaskGroupResponse({
  /// TaskGroup name. The system generates this field based on parent Job name. For example: "projects/123456/locations/us-west1/jobs/job01/taskGroups/group01".
  required final pulumi.Input<String> name,

  /// Max number of tasks that can run in parallel. Default to min(task_count, parallel tasks per job limit). See: [Job Limits](https://cloud.google.com/batch/quotas#job_limits). Field parallelism must be 1 if the scheduling_policy is IN_ORDER.
  required final pulumi.Input<String> parallelism,

  /// When true, Batch will configure SSH to allow passwordless login between VMs running the Batch tasks in the same TaskGroup.
  required final pulumi.Input<bool> permissiveSsh,

  /// When true, Batch will populate a file with a list of all VMs assigned to the TaskGroup and set the BATCH_HOSTS_FILE environment variable to the path of that file. Defaults to false.
  required final pulumi.Input<bool> requireHostsFile,

  /// Scheduling policy for Tasks in the TaskGroup. The default value is AS_SOON_AS_POSSIBLE.
  required final pulumi.Input<String> schedulingPolicy,

  /// Number of Tasks in the TaskGroup. Default is 1.
  required final pulumi.Input<String> taskCount,

  /// Max number of tasks that can be run on a VM at the same time. If not specified, the system will decide a value based on available compute resources on a VM and task requirements.
  required final pulumi.Input<String> taskCountPerNode,

  /// An array of environment variable mappings, which are passed to Tasks with matching indices. If task_environments is used then task_count should not be specified in the request (and will be ignored). Task count will be the length of task_environments. Tasks get a BATCH_TASK_INDEX and BATCH_TASK_COUNT environment variable, in addition to any environment variables set in task_environments, specifying the number of Tasks in the Task's parent TaskGroup, and the specific Task's index in the TaskGroup (0 through BATCH_TASK_COUNT - 1).
  required final pulumi.Input<List<EnvironmentResponse>> taskEnvironments,

  /// Tasks in the group share the same task spec.
  required final pulumi.Input<TaskSpecResponse> taskSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parallelism': parallelism,
      'permissiveSsh': permissiveSsh,
      'requireHostsFile': requireHostsFile,
      'schedulingPolicy': schedulingPolicy,
      'taskCount': taskCount,
      'taskCountPerNode': taskCountPerNode,
      'taskEnvironments':
          pulumi.Input.mapInputValue<
            List<EnvironmentResponse>,
            List<Map<String, dynamic>>
          >(
            taskEnvironments,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'taskSpec':
          pulumi.Input.mapInputValue<TaskSpecResponse, Map<String, dynamic>>(
            taskSpec,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parallelism: pulumi.decodeInput(map['parallelism'], pulumi.decodeString),
      permissiveSsh: pulumi.decodeInput(
        map['permissiveSsh'],
        pulumi.decodeBool,
      ),
      requireHostsFile: pulumi.decodeInput(
        map['requireHostsFile'],
        pulumi.decodeBool,
      ),
      schedulingPolicy: pulumi.decodeInput(
        map['schedulingPolicy'],
        pulumi.decodeString,
      ),
      taskCount: pulumi.decodeInput(map['taskCount'], pulumi.decodeString),
      taskCountPerNode: pulumi.decodeInput(
        map['taskCountPerNode'],
        pulumi.decodeString,
      ),
      taskEnvironments: pulumi.decodeInput(
        map['taskEnvironments'],
        (value) => pulumi.decodeObjectList(value, EnvironmentResponse.fromMap),
      ),
      taskSpec: pulumi.decodeObjectInput(
        map['taskSpec'],
        TaskSpecResponse.fromMap,
      ),
    );
  }
}
