// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_queue_compute_environment_order.dart';
import 'job_queue_job_state_time_limit_action.dart';
import 'job_queue_timeouts.dart';

/// Input properties used for looking up and filtering JobQueue resources.
class const JobQueueState({
  /// ARN of the job queue.
  final pulumi.Input<String?>? arn,

  /// Set of compute environments mapped to a job queue and their order relative to each other. The job scheduler uses this parameter to determine which compute environment runs a specific job. Compute environments must be in the VALID state before you can associate them with a job queue. You can associate up to three compute environments with a job queue.
  final pulumi.Input<List<JobQueueComputeEnvironmentOrder>?>?
  computeEnvironmentOrders,

  /// Set of job state time limit actions mapped to a job queue. Specifies an action that AWS Batch will take after the job has remained at the head of the queue in the specified state for longer than the specified time.
  final pulumi.Input<List<JobQueueJobStateTimeLimitAction>?>?
  jobStateTimeLimitActions,

  /// Name of the job queue.
  final pulumi.Input<String?>? name,

  /// Priority of the job queue. Job queues with a higher priority are evaluated first when associated with the same compute environment.
  final pulumi.Input<int?>? priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the fair share scheduling policy. If this parameter is specified, the job queue uses a fair share scheduling policy. If this parameter isn't specified, the job queue uses a first in, first out (FIFO) scheduling policy. After a job queue is created, you can replace but can't remove the fair share scheduling policy.
  final pulumi.Input<String?>? schedulingPolicyArn,

  /// State of the job queue. Must be one of: `ENABLED` or `DISABLED`
  final pulumi.Input<String?>? state,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<JobQueueTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'computeEnvironmentOrders':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobQueueComputeEnvironmentOrder>,
            List<Map<String, dynamic>>
          >(
            computeEnvironmentOrders,
            (value) =>
                pulumi.Input.encodeList<
                  JobQueueComputeEnvironmentOrder,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'jobStateTimeLimitActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobQueueJobStateTimeLimitAction>,
            List<Map<String, dynamic>>
          >(
            jobStateTimeLimitActions,
            (value) =>
                pulumi.Input.encodeList<
                  JobQueueJobStateTimeLimitAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'priority': ?priority,
      'region': ?region,
      'schedulingPolicyArn': ?schedulingPolicyArn,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            JobQueueTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      computeEnvironmentOrders: pulumi.decodeOptionalInput(
        map['computeEnvironmentOrders'],
        (value) => pulumi.decodeObjectList(
          value,
          JobQueueComputeEnvironmentOrder.fromMap,
        ),
      ),
      jobStateTimeLimitActions: pulumi.decodeOptionalInput(
        map['jobStateTimeLimitActions'],
        (value) => pulumi.decodeObjectList(
          value,
          JobQueueJobStateTimeLimitAction.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schedulingPolicyArn: pulumi.decodeOptionalInput(
        map['schedulingPolicyArn'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        JobQueueTimeouts.fromMap,
      ),
    );
  }
}
