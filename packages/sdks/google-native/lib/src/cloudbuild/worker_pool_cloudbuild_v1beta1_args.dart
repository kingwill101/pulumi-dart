// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_config_cloudbuild_v1beta1.dart';
import 'worker_config_cloudbuild_v1beta1.dart';

/// {@template pulumi_cloudbuild_v1beta1_worker_pool_cloudbuild_v1beta1_args_doc}
/// The set of arguments for WorkerPool.
/// {@endtemplate}
/// {@macro pulumi_cloudbuild_v1beta1_worker_pool_cloudbuild_v1beta1_args_doc}
class const WorkerPoolCloudbuildV1beta1Args({
  /// User specified annotations. See https://google.aip.dev/128#annotations for more details such as format and size limitations.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// A user-specified, human-readable name for the `WorkerPool`. If provided, this value must be 1-63 characters.
  final pulumi.Input<String?>? displayName,
  final pulumi.Input<String?>? location,

  /// Network configuration for the `WorkerPool`.
  final pulumi.Input<NetworkConfigCloudbuildV1beta1?>? networkConfig,
  final pulumi.Input<String?>? project,

  /// Worker configuration for the `WorkerPool`.
  final pulumi.Input<WorkerConfigCloudbuildV1beta1?>? workerConfig,

  /// Required. Immutable. The ID to use for the `WorkerPool`, which will become the final component of the resource name. This value should be 1-63 characters, and valid characters are /a-z-/.
  required final pulumi.Input<String> workerPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'displayName': ?displayName,
      'location': ?location,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfigCloudbuildV1beta1,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'project': ?project,
      'workerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerConfigCloudbuildV1beta1,
            Map<String, dynamic>
          >(workerConfig, (value) => value.toMap()),
      'workerPoolId': workerPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        NetworkConfigCloudbuildV1beta1.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      workerConfig: pulumi.decodeOptionalObjectInput(
        map['workerConfig'],
        WorkerConfigCloudbuildV1beta1.fromMap,
      ),
      workerPoolId: pulumi.decodeInput(
        map['workerPoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
