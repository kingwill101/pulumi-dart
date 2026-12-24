// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container.dart';
import 'volume.dart';

/// TaskSpec is a description of a task.
class const TaskSpec({
  /// Optional. List of containers belonging to the task. We disallow a number of fields on this Container. Only a single container may be provided.
  final pulumi.Input<List<Container>?>? containers,

  /// Optional. Number of retries allowed per task, before marking this job failed. Defaults to 3.
  final pulumi.Input<int?>? maxRetries,

  /// Optional. Email address of the IAM service account associated with the task of a job execution. The service account represents the identity of the running task, and determines what permissions the task has. If not provided, the task will use the project's default service account.
  final pulumi.Input<String?>? serviceAccountName,

  /// Optional. Duration in seconds the task may be active before the system will actively try to mark it failed and kill associated containers. This applies per attempt of a task, meaning each retry can run for the full timeout. Defaults to 600 seconds.
  final pulumi.Input<String?>? timeoutSeconds,

  /// Optional. List of volumes that can be mounted by containers belonging to the task.
  final pulumi.Input<List<Volume>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers':
          ?pulumi.Input.mapOptionalInputValue<
            List<Container>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) => pulumi.Input.encodeList<Container, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'maxRetries': ?maxRetries,
      'serviceAccountName': ?serviceAccountName,
      'timeoutSeconds': ?timeoutSeconds,
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<Volume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) => pulumi.Input.encodeList<Volume, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeOptionalInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(value, Container.fromMap),
      ),
      maxRetries: pulumi.decodeOptionalInput(
        map['maxRetries'],
        pulumi.decodeInt,
      ),
      serviceAccountName: pulumi.decodeOptionalInput(
        map['serviceAccountName'],
        pulumi.decodeString,
      ),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeString,
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, Volume.fromMap),
      ),
    );
  }
}
