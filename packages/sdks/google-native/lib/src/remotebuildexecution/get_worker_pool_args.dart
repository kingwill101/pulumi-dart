// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_remotebuildexecution_v1alpha_get_worker_pool_args_doc}
/// Arguments for getWorkerPool.
/// {@endtemplate}
/// {@macro pulumi_remotebuildexecution_v1alpha_get_worker_pool_args_doc}
class const GetWorkerPoolArgs({
  required final pulumi.Input<String> instanceId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> workerpoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': instanceId,
      'project': ?project,
      'workerpoolId': workerpoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      workerpoolId: pulumi.decodeInput(
        map['workerpoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
