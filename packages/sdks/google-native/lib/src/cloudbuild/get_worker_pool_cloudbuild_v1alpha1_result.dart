// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_config_response_cloudbuild_v1alpha1.dart';

/// Result data returned by getWorkerPool.
class const GetWorkerPoolCloudbuildV1alpha1Result({
  /// Time at which the request to create the `WorkerPool` was received.
  final String? createTime,

  /// Time at which the request to delete the `WorkerPool` was received.
  final String? deleteTime,

  /// User-defined name of the `WorkerPool`.
  final String? name,

  /// The project ID of the GCP project for which the `WorkerPool` is created.
  final String? project,

  /// List of regions to create the `WorkerPool`. Regions can't be empty. If Cloud Build adds a new GCP region in the future, the existing `WorkerPool` will not be enabled in the new region automatically; you must add the new region to the `regions` field to enable the `WorkerPool` in that region.
  final List<String>? regions,

  /// The service account used to manage the `WorkerPool`. The service account must have the Compute Instance Admin (Beta) permission at the project level.
  final String? serviceAccountEmail,

  /// WorkerPool Status.
  final String? status,

  /// Time at which the request to update the `WorkerPool` was received.
  final String? updateTime,

  /// Configuration to be used for a creating workers in the `WorkerPool`.
  final WorkerConfigResponseCloudbuildV1alpha1? workerConfig,

  /// Total number of workers to be created across all requested regions.
  final String? workerCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'name': ?name,
      'project': ?project,
      'regions': ?regions,
      'serviceAccountEmail': ?serviceAccountEmail,
      'status': ?status,
      'updateTime': ?updateTime,
      'workerConfig': ?workerConfig?.toMap(),
      'workerCount': ?workerCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      regions: pulumi.decodeOptional(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceAccountEmail: pulumi.decodeOptional(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      workerConfig: pulumi.decodeNullableObject(
        map['workerConfig'],
        WorkerConfigResponseCloudbuildV1alpha1.fromMap,
      ),
      workerCount: pulumi.decodeOptional(
        map['workerCount'],
        pulumi.decodeString,
      ),
    );
  }
}
