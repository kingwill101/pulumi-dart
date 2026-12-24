// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudbuild_v1alpha1_get_worker_pool_cloudbuild_v1alpha1_args_doc}
/// Arguments for getWorkerPool.
/// {@endtemplate}
/// {@macro pulumi_cloudbuild_v1alpha1_get_worker_pool_cloudbuild_v1alpha1_args_doc}
class const GetWorkerPoolCloudbuildV1alpha1Args({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> workerPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'workerPoolId': workerPoolId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      workerPoolId: pulumi.decodeInput(
        map['workerPoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
