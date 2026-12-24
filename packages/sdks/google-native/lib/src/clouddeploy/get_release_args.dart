// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_clouddeploy_v1_get_release_args_doc}
/// Arguments for getRelease.
/// {@endtemplate}
/// {@macro pulumi_clouddeploy_v1_get_release_args_doc}
class const GetReleaseArgs({
  required final pulumi.Input<String> deliveryPipelineId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> releaseId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryPipelineId': deliveryPipelineId,
      'location': location,
      'project': ?project,
      'releaseId': releaseId,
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
    );
  }
}
