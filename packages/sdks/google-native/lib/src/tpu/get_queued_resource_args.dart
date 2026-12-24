// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_tpu_v2alpha1_get_queued_resource_args_doc}
/// Arguments for getQueuedResource.
/// {@endtemplate}
/// {@macro pulumi_tpu_v2alpha1_get_queued_resource_args_doc}
class const GetQueuedResourceArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> queuedResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'queuedResourceId': queuedResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      queuedResourceId: pulumi.decodeInput(
        map['queuedResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
