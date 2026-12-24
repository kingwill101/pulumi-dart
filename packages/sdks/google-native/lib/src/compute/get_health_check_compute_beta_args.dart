// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_health_check_compute_beta_args_doc}
/// Arguments for getHealthCheck.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_health_check_compute_beta_args_doc}
class const GetHealthCheckComputeBetaArgs({
  required final pulumi.Input<String> healthCheck,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'healthCheck': healthCheck, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheck: pulumi.decodeInput(map['healthCheck'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
