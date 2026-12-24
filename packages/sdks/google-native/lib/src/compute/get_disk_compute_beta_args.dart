// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_disk_compute_beta_args_doc}
/// Arguments for getDisk.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_disk_compute_beta_args_doc}
class const GetDiskComputeBetaArgs({
  required final pulumi.Input<String> disk,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disk': disk, 'project': ?project, 'zone': zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disk: pulumi.decodeInput(map['disk'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
