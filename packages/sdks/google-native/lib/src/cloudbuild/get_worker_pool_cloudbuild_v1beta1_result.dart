// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_config_response_cloudbuild_v1beta1.dart';
import 'worker_config_response_cloudbuild_v1beta1.dart';

/// Result data returned by getWorkerPool.
class const GetWorkerPoolCloudbuildV1beta1Result({
  /// User specified annotations. See https://google.aip.dev/128#annotations for more details such as format and size limitations.
  final Map<String, String>? annotations,

  /// Time at which the request to create the `WorkerPool` was received.
  final String? createTime,

  /// Time at which the request to delete the `WorkerPool` was received.
  final String? deleteTime,

  /// A user-specified, human-readable name for the `WorkerPool`. If provided, this value must be 1-63 characters.
  final String? displayName,

  /// Checksum computed by the server. May be sent on update and delete requests to ensure that the client has an up-to-date value before proceeding.
  final String? etag,

  /// The resource name of the `WorkerPool`, with format `projects/{project}/locations/{location}/workerPools/{worker_pool}`. The value of `{worker_pool}` is provided by `worker_pool_id` in `CreateWorkerPool` request and the value of `{location}` is determined by the endpoint accessed.
  final String? name,

  /// Network configuration for the `WorkerPool`.
  final NetworkConfigResponseCloudbuildV1beta1? networkConfig,

  /// `WorkerPool` state.
  final String? state,

  /// A unique identifier for the `WorkerPool`.
  final String? uid,

  /// Time at which the request to update the `WorkerPool` was received.
  final String? updateTime,

  /// Worker configuration for the `WorkerPool`.
  final WorkerConfigResponseCloudbuildV1beta1? workerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'displayName': ?displayName,
      'etag': ?etag,
      'name': ?name,
      'networkConfig': ?networkConfig?.toMap(),
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'workerConfig': ?workerConfig?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeNullableObject(
        map['networkConfig'],
        NetworkConfigResponseCloudbuildV1beta1.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      workerConfig: pulumi.decodeNullableObject(
        map['workerConfig'],
        WorkerConfigResponseCloudbuildV1beta1.fromMap,
      ),
    );
  }
}
