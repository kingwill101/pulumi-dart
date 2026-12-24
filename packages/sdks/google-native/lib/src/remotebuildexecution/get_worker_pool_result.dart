// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_remotebuildexecution_admin_v1alpha_autoscale_response.dart';
import 'google_devtools_remotebuildexecution_admin_v1alpha_worker_config_response.dart';

/// Result data returned by getWorkerPool.
class const GetWorkerPoolResult({
  /// The autoscale policy to apply on a pool.
  final GoogleDevtoolsRemotebuildexecutionAdminV1alphaAutoscaleResponse?
  autoscale,

  /// Channel specifies the release channel of the pool.
  final String? channel,

  /// WorkerPool resource name formatted as: `projects/[PROJECT_ID]/instances/[INSTANCE_ID]/workerpools/[POOL_ID]`. name should not be populated when creating a worker pool since it is provided in the `poolId` field.
  final String? name,

  /// State of the worker pool.
  final String? state,

  /// Specifies the properties, such as machine type and disk size, used for creating workers in a worker pool.
  final GoogleDevtoolsRemotebuildexecutionAdminV1alphaWorkerConfigResponse?
  workerConfig,

  /// The desired number of workers in the worker pool. Must be a value between 0 and 15000.
  final String? workerCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscale': ?autoscale?.toMap(),
      'channel': ?channel,
      'name': ?name,
      'state': ?state,
      'workerConfig': ?workerConfig?.toMap(),
      'workerCount': ?workerCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscale: pulumi.decodeNullableObject(
        map['autoscale'],
        GoogleDevtoolsRemotebuildexecutionAdminV1alphaAutoscaleResponse.fromMap,
      ),
      channel: pulumi.decodeOptional(map['channel'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      workerConfig: pulumi.decodeNullableObject(
        map['workerConfig'],
        GoogleDevtoolsRemotebuildexecutionAdminV1alphaWorkerConfigResponse
            .fromMap,
      ),
      workerCount: pulumi.decodeOptional(
        map['workerCount'],
        pulumi.decodeString,
      ),
    );
  }
}
