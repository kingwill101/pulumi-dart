// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_config_response_cloudbuild_v1alpha2.dart';
import 'worker_config_response_cloudbuild_v1alpha2.dart';

/// Result data returned by getWorkerPool.
class const GetWorkerPoolCloudbuildV1alpha2Result({
  /// Time at which the request to create the `WorkerPool` was received.
  final String? createTime,

  /// Time at which the request to delete the `WorkerPool` was received.
  final String? deleteTime,

  /// The resource name of the `WorkerPool`. Format of the name is `projects/{project_id}/workerPools/{worker_pool_id}`, where the value of {worker_pool_id} is provided in the CreateWorkerPool request.
  final String? name,

  /// Network configuration for the `WorkerPool`.
  final NetworkConfigResponseCloudbuildV1alpha2? networkConfig,

  /// Immutable. The region where the `WorkerPool` runs. Only "us-central1" is currently supported. Note that `region` cannot be changed once the `WorkerPool` is created.
  final String? region,

  /// WorkerPool state.
  final String? state,

  /// Time at which the request to update the `WorkerPool` was received.
  final String? updateTime,

  /// Worker configuration for the `WorkerPool`.
  final WorkerConfigResponseCloudbuildV1alpha2? workerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'name': ?name,
      'networkConfig': ?networkConfig?.toMap(),
      'region': ?region,
      'state': ?state,
      'updateTime': ?updateTime,
      'workerConfig': ?workerConfig?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeNullableObject(
        map['networkConfig'],
        NetworkConfigResponseCloudbuildV1alpha2.fromMap,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      workerConfig: pulumi.decodeNullableObject(
        map['workerConfig'],
        WorkerConfigResponseCloudbuildV1alpha2.fromMap,
      ),
    );
  }
}
