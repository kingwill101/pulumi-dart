// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_clouddeploy_v1_get_rollout_args_doc}
/// Arguments for getRollout.
/// {@endtemplate}
/// {@macro pulumi_clouddeploy_v1_get_rollout_args_doc}
class const GetRolloutArgs({
  required final pulumi.Input<String> deliveryPipelineId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> releaseId,
  required final pulumi.Input<String> rolloutId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryPipelineId': deliveryPipelineId,
      'location': location,
      'project': ?project,
      'releaseId': releaseId,
      'rolloutId': rolloutId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryPipelineId: pulumi.decodeInput(
        map['deliveryPipelineId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      releaseId: pulumi.decodeInput(map['releaseId'], pulumi.decodeString),
      rolloutId: pulumi.decodeInput(map['rolloutId'], pulumi.decodeString),
    );
  }
}
