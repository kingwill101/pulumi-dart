// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_remotebuildexecution_admin_v1alpha_autoscale.dart';
import 'google_devtools_remotebuildexecution_admin_v1alpha_worker_config.dart';

/// {@template pulumi_remotebuildexecution_v1alpha_worker_pool_args_doc}
/// The set of arguments for WorkerPool.
/// {@endtemplate}
/// {@macro pulumi_remotebuildexecution_v1alpha_worker_pool_args_doc}
class const WorkerPoolArgs({
  /// The autoscale policy to apply on a pool.
  final pulumi.Input<GoogleDevtoolsRemotebuildexecutionAdminV1alphaAutoscale?>?
  autoscale,

  /// Channel specifies the release channel of the pool.
  final pulumi.Input<String?>? channel,
  required final pulumi.Input<String> instanceId,

  /// WorkerPool resource name formatted as: `projects/[PROJECT_ID]/instances/[INSTANCE_ID]/workerpools/[POOL_ID]`. name should not be populated when creating a worker pool since it is provided in the `poolId` field.
  final pulumi.Input<String?>? name,

  /// Resource name of the instance in which to create the new worker pool. Format: `projects/[PROJECT_ID]/instances/[INSTANCE_ID]`.
  final pulumi.Input<String?>? parent,

  /// ID of the created worker pool. A valid pool ID must: be 6-50 characters long, contain only lowercase letters, digits, hyphens and underscores, start with a lowercase letter, and end with a lowercase letter or a digit.
  final pulumi.Input<String?>? poolId,
  final pulumi.Input<String?>? project,

  /// Specifies the properties, such as machine type and disk size, used for creating workers in a worker pool.
  final pulumi.Input<
    GoogleDevtoolsRemotebuildexecutionAdminV1alphaWorkerConfig?
  >?
  workerConfig,

  /// The desired number of workers in the worker pool. Must be a value between 0 and 15000.
  final pulumi.Input<String?>? workerCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscale':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsRemotebuildexecutionAdminV1alphaAutoscale,
            Map<String, dynamic>
          >(autoscale, (value) => value.toMap()),
      'channel': ?channel,
      'instanceId': instanceId,
      'name': ?name,
      'parent': ?parent,
      'poolId': ?poolId,
      'project': ?project,
      'workerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsRemotebuildexecutionAdminV1alphaWorkerConfig,
            Map<String, dynamic>
          >(workerConfig, (value) => value.toMap()),
      'workerCount': ?workerCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscale: pulumi.decodeOptionalObjectInput(
        map['autoscale'],
        GoogleDevtoolsRemotebuildexecutionAdminV1alphaAutoscale.fromMap,
      ),
      channel: pulumi.decodeOptionalInput(map['channel'], pulumi.decodeString),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      poolId: pulumi.decodeOptionalInput(map['poolId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      workerConfig: pulumi.decodeOptionalObjectInput(
        map['workerConfig'],
        GoogleDevtoolsRemotebuildexecutionAdminV1alphaWorkerConfig.fromMap,
      ),
      workerCount: pulumi.decodeOptionalInput(
        map['workerCount'],
        pulumi.decodeString,
      ),
    );
  }
}
