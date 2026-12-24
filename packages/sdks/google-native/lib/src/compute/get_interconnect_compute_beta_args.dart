// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_interconnect_compute_beta_args_doc}
/// Arguments for getInterconnect.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_interconnect_compute_beta_args_doc}
class const GetInterconnectComputeBetaArgs({
  required final pulumi.Input<String> interconnect,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'interconnect': interconnect, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interconnect: pulumi.decodeInput(
        map['interconnect'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
