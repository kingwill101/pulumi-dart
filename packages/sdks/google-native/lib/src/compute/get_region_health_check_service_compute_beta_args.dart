// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_region_health_check_service_compute_beta_args_doc}
/// Arguments for getRegionHealthCheckService.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_region_health_check_service_compute_beta_args_doc}
class const GetRegionHealthCheckServiceComputeBetaArgs({
  required final pulumi.Input<String> healthCheckService,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthCheckService': healthCheckService,
      'project': ?project,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheckService: pulumi.decodeInput(
        map['healthCheckService'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
