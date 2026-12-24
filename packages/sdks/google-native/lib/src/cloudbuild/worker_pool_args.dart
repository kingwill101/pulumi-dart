// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_pool_v1_config.dart';

/// {@template pulumi_cloudbuild_v1_worker_pool_args_doc}
/// The set of arguments for WorkerPool.
/// {@endtemplate}
/// {@macro pulumi_cloudbuild_v1_worker_pool_args_doc}
class const WorkerPoolArgs({
  /// User specified annotations. See https://google.aip.dev/128#annotations for more details such as format and size limitations.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// A user-specified, human-readable name for the `WorkerPool`. If provided, this value must be 1-63 characters.
  final pulumi.Input<String?>? displayName,
  final pulumi.Input<String?>? location,

  /// Legacy Private Pool configuration.
  final pulumi.Input<PrivatePoolV1Config?>? privatePoolV1Config,
  final pulumi.Input<String?>? project,

  /// Required. Immutable. The ID to use for the `WorkerPool`, which will become the final component of the resource name. This value should be 1-63 characters, and valid characters are /a-z-/.
  required final pulumi.Input<String> workerPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'displayName': ?displayName,
      'location': ?location,
      'privatePoolV1Config':
          ?pulumi.Input.mapOptionalInputValue<
            PrivatePoolV1Config,
            Map<String, dynamic>
          >(privatePoolV1Config, (value) => value.toMap()),
      'project': ?project,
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
      privatePoolV1Config: pulumi.decodeOptionalObjectInput(
        map['privatePoolV1Config'],
        PrivatePoolV1Config.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      workerPoolId: pulumi.decodeInput(
        map['workerPoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
