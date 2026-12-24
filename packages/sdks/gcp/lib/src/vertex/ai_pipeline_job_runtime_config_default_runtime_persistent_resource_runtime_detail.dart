// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiPipelineJobRuntimeConfigDefaultRuntimePersistentResourceRuntimeDetail({
  /// (Optional, Beta)
  /// PersistentResource name, format: `projects/{project}/locations/{location}/persistentResources/{persistent_resource}`.
  final pulumi.Input<String?>? persistentResourceName,

  /// (Optional, Beta)
  /// Sets the behavior when a task has reached the defined wait duration while waiting for task resources to become available in the specified persistent resource.
  /// Possible values are: `TASK_RESOURCE_UNAVAILABLE_TIMEOUT_BEHAVIOR_UNSPECIFIED`, `FAIL`, `FALL_BACK_TO_ON_DEMAND`.
  final pulumi.Input<String?>? taskResourceUnavailableTimeoutBehavior,

  /// (Optional, Beta)
  /// The maxWaitTime for the task if the persistent resource is unavailable.
  final pulumi.Input<String?>? taskResourceUnavailableWaitTimeMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'persistentResourceName': ?persistentResourceName,
      'taskResourceUnavailableTimeoutBehavior':
          ?taskResourceUnavailableTimeoutBehavior,
      'taskResourceUnavailableWaitTimeMs': ?taskResourceUnavailableWaitTimeMs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      persistentResourceName: pulumi.decodeOptionalInput(
        map['persistentResourceName'],
        pulumi.decodeString,
      ),
      taskResourceUnavailableTimeoutBehavior: pulumi.decodeOptionalInput(
        map['taskResourceUnavailableTimeoutBehavior'],
        pulumi.decodeString,
      ),
      taskResourceUnavailableWaitTimeMs: pulumi.decodeOptionalInput(
        map['taskResourceUnavailableWaitTimeMs'],
        pulumi.decodeString,
      ),
    );
  }
}
