// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_policy_response.dart';
import 'job_notification_response.dart';
import 'job_status_response.dart';
import 'logs_policy_response.dart';
import 'task_group_response.dart';

/// Result data returned by getJob.
class const GetJobResult({
  /// Compute resource allocation for all TaskGroups in the Job.
  final AllocationPolicyResponse? allocationPolicy,

  /// When the Job was created.
  final String? createTime,

  /// Labels for the Job. Labels could be user provided or system generated. For example, "labels": { "department": "finance", "environment": "test" } You can assign up to 64 labels. [Google Compute Engine label restrictions](https://cloud.google.com/compute/docs/labeling-resources#restrictions) apply. Label names that start with "goog-" or "google-" are reserved.
  final Map<String, String>? labels,

  /// Log preservation policy for the Job.
  final LogsPolicyResponse? logsPolicy,

  /// Job name. For example: "projects/123456/locations/us-central1/jobs/job01".
  final String? name,

  /// Notification configurations.
  final List<JobNotificationResponse>? notifications,

  /// Priority of the Job. The valid value range is [0, 100). Default value is 0. Higher value indicates higher priority. A job with higher priority value is more likely to run earlier if all other requirements are satisfied.
  final String? priority,

  /// Job status. It is read only for users.
  final JobStatusResponse? status,

  /// TaskGroups in the Job. Only one TaskGroup is supported now.
  final List<TaskGroupResponse>? taskGroups,

  /// A system generated unique ID (in UUID4 format) for the Job.
  final String? uid,

  /// The last time the Job was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationPolicy': ?allocationPolicy?.toMap(),
      'createTime': ?createTime,
      'labels': ?labels,
      'logsPolicy': ?logsPolicy?.toMap(),
      'name': ?name,
      'notifications': ?switch (notifications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            JobNotificationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'priority': ?priority,
      'status': ?status?.toMap(),
      'taskGroups': ?switch (taskGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TaskGroupResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationPolicy: pulumi.decodeNullableObject(
        map['allocationPolicy'],
        AllocationPolicyResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      logsPolicy: pulumi.decodeNullableObject(
        map['logsPolicy'],
        LogsPolicyResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notifications: pulumi.decodeOptional(
        map['notifications'],
        (value) =>
            pulumi.decodeObjectList(value, JobNotificationResponse.fromMap),
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeString),
      status: pulumi.decodeNullableObject(
        map['status'],
        JobStatusResponse.fromMap,
      ),
      taskGroups: pulumi.decodeOptional(
        map['taskGroups'],
        (value) => pulumi.decodeObjectList(value, TaskGroupResponse.fromMap),
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
