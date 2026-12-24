// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_instance_group_manager_resize_request_compute_beta_args_doc}
/// Arguments for getInstanceGroupManagerResizeRequest.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_instance_group_manager_resize_request_compute_beta_args_doc}
class const GetInstanceGroupManagerResizeRequestComputeBetaArgs({
  required final pulumi.Input<String> instanceGroupManager,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> resizeRequest,
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceGroupManager': instanceGroupManager,
      'project': ?project,
      'resizeRequest': resizeRequest,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceGroupManager: pulumi.decodeInput(
        map['instanceGroupManager'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      resizeRequest: pulumi.decodeInput(
        map['resizeRequest'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
