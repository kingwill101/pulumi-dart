// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_target_instance_compute_beta_args_doc}
/// Arguments for getTargetInstance.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_target_instance_compute_beta_args_doc}
class const GetTargetInstanceComputeBetaArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> targetInstance,
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'targetInstance': targetInstance,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      targetInstance: pulumi.decodeInput(
        map['targetInstance'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
