// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_queue_compute_environment_order.dart';
import 'get_job_queue_job_state_time_limit_action.dart';

/// Result data returned by getJobQueue.
class const GetJobQueueResult({
  /// ARN of the job queue.
  final String? arn,

  /// Compute environments that are attached to the job queue and the order in which job placement is preferred. Compute environments are selected for job placement in ascending order.
  final List<GetJobQueueComputeEnvironmentOrder>? computeEnvironmentOrders,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Action that AWS Batch takes after the job has remained at the head of the queue in the specified state for longer than the specified time.
  final List<GetJobQueueJobStateTimeLimitAction>? jobStateTimeLimitActions,
  final String? name,

  /// Priority of the job queue. Job queues with a higher priority are evaluated first when associated with the same compute environment.
  final int? priority,
  final String? region,

  /// ARN of the fair share scheduling policy. If this attribute has a value, the job queue uses a fair share scheduling policy. If this attribute does not have a value, the job queue uses a first in, first out (FIFO) scheduling policy.
  final String? schedulingPolicyArn,

  /// Ability of the queue to accept new jobs (for example, `ENABLED` or `DISABLED`).
  final String? state,

  /// Current status of the job queue (for example, `CREATING` or `VALID`).
  final String? status,

  /// Short, human-readable string to provide additional details about the current status of the job queue.
  final String? statusReason,

  /// Key-value map of resource tags.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'computeEnvironmentOrders': ?switch (computeEnvironmentOrders) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetJobQueueComputeEnvironmentOrder,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'jobStateTimeLimitActions': ?switch (jobStateTimeLimitActions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetJobQueueJobStateTimeLimitAction,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'priority': ?priority,
      'region': ?region,
      'schedulingPolicyArn': ?schedulingPolicyArn,
      'state': ?state,
      'status': ?status,
      'statusReason': ?statusReason,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      computeEnvironmentOrders: pulumi.decodeOptional(
        map['computeEnvironmentOrders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobQueueComputeEnvironmentOrder.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jobStateTimeLimitActions: pulumi.decodeOptional(
        map['jobStateTimeLimitActions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobQueueJobStateTimeLimitAction.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      schedulingPolicyArn: pulumi.decodeOptional(
        map['schedulingPolicyArn'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptional(
        map['statusReason'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
