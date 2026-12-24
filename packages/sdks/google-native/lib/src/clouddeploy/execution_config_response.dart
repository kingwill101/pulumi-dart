// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_pool_response.dart';
import 'private_pool_response.dart';

/// Configuration of the environment to use when calling Skaffold.
class const ExecutionConfigResponse({
  /// Optional. Cloud Storage location in which to store execution outputs. This can either be a bucket ("gs://my-bucket") or a path within a bucket ("gs://my-bucket/my-dir"). If unspecified, a default bucket located in the same region will be used.
  required final pulumi.Input<String> artifactStorage,

  /// Optional. Use default Cloud Build pool.
  required final pulumi.Input<DefaultPoolResponse> defaultPool,

  /// Optional. Execution timeout for a Cloud Build Execution. This must be between 10m and 24h in seconds format. If unspecified, a default timeout of 1h is used.
  required final pulumi.Input<String> executionTimeout,

  /// Optional. Use private Cloud Build pool.
  required final pulumi.Input<PrivatePoolResponse> privatePool,

  /// Optional. Google service account to use for execution. If unspecified, the project execution service account (-compute@developer.gserviceaccount.com) is used.
  required final pulumi.Input<String> serviceAccount,

  /// Usages when this configuration should be applied.
  required final pulumi.Input<List<String>> usages,

  /// Optional. The resource name of the `WorkerPool`, with the format `projects/{project}/locations/{location}/workerPools/{worker_pool}`. If this optional field is unspecified, the default Cloud Build pool will be used.
  required final pulumi.Input<String> workerPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactStorage': artifactStorage,
      'defaultPool':
          pulumi.Input.mapInputValue<DefaultPoolResponse, Map<String, dynamic>>(
            defaultPool,
            (value) => value.toMap(),
          ),
      'executionTimeout': executionTimeout,
      'privatePool':
          pulumi.Input.mapInputValue<PrivatePoolResponse, Map<String, dynamic>>(
            privatePool,
            (value) => value.toMap(),
          ),
      'serviceAccount': serviceAccount,
      'usages': usages,
      'workerPool': workerPool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactStorage: pulumi.decodeInput(
        map['artifactStorage'],
        pulumi.decodeString,
      ),
      defaultPool: pulumi.decodeObjectInput(
        map['defaultPool'],
        DefaultPoolResponse.fromMap,
      ),
      executionTimeout: pulumi.decodeInput(
        map['executionTimeout'],
        pulumi.decodeString,
      ),
      privatePool: pulumi.decodeObjectInput(
        map['privatePool'],
        PrivatePoolResponse.fromMap,
      ),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      usages: pulumi.decodeInput(
        map['usages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workerPool: pulumi.decodeInput(map['workerPool'], pulumi.decodeString),
    );
  }
}
