import 'package:pulumi/pulumi.dart' as pulumi;

/// Executions stage states allow the same set of values as JobState.
enum ExecutionStageStateExecutionStageState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  jobStateUnknown("JOB_STATE_UNKNOWN"),
  jobStateStopped("JOB_STATE_STOPPED"),
  jobStateRunning("JOB_STATE_RUNNING"),
  jobStateDone("JOB_STATE_DONE"),
  jobStateFailed("JOB_STATE_FAILED"),
  jobStateCancelled("JOB_STATE_CANCELLED"),
  jobStateUpdated("JOB_STATE_UPDATED"),
  jobStateDraining("JOB_STATE_DRAINING"),
  jobStateDrained("JOB_STATE_DRAINED"),
  jobStatePending("JOB_STATE_PENDING"),
  jobStateCancelling("JOB_STATE_CANCELLING"),
  jobStateQueued("JOB_STATE_QUEUED"),
  jobStateResourceCleaningUp("JOB_STATE_RESOURCE_CLEANING_UP");

  static ExecutionStageStateExecutionStageState fromValue(String value) =>
      switch (value) {
        "JOB_STATE_UNKNOWN" => .jobStateUnknown,
        "JOB_STATE_STOPPED" => .jobStateStopped,
        "JOB_STATE_RUNNING" => .jobStateRunning,
        "JOB_STATE_DONE" => .jobStateDone,
        "JOB_STATE_FAILED" => .jobStateFailed,
        "JOB_STATE_CANCELLED" => .jobStateCancelled,
        "JOB_STATE_UPDATED" => .jobStateUpdated,
        "JOB_STATE_DRAINING" => .jobStateDraining,
        "JOB_STATE_DRAINED" => .jobStateDrained,
        "JOB_STATE_PENDING" => .jobStatePending,
        "JOB_STATE_CANCELLING" => .jobStateCancelling,
        "JOB_STATE_QUEUED" => .jobStateQueued,
        "JOB_STATE_RESOURCE_CLEANING_UP" => .jobStateResourceCleaningUp,
        _ => throw ArgumentError(
          'Unknown ExecutionStageStateExecutionStageState value: $value',
        ),
      };
}
