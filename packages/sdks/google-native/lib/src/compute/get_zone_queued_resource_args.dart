// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_alpha_get_zone_queued_resource_args_doc}
/// Arguments for getZoneQueuedResource.
/// {@endtemplate}
/// {@macro pulumi_compute_alpha_get_zone_queued_resource_args_doc}
class const GetZoneQueuedResourceArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> queuedResource,
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'queuedResource': queuedResource,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      queuedResource: pulumi.decodeInput(
        map['queuedResource'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
