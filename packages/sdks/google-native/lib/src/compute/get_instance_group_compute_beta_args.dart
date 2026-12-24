// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_instance_group_compute_beta_args_doc}
/// Arguments for getInstanceGroup.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_instance_group_compute_beta_args_doc}
class const GetInstanceGroupComputeBetaArgs({
  required final pulumi.Input<String> instanceGroup,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceGroup': instanceGroup,
      'project': ?project,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceGroup: pulumi.decodeInput(
        map['instanceGroup'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
