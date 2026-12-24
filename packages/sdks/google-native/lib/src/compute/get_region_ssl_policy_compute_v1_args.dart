// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_v1_get_region_ssl_policy_compute_v1_args_doc}
/// Arguments for getRegionSslPolicy.
/// {@endtemplate}
/// {@macro pulumi_compute_v1_get_region_ssl_policy_compute_v1_args_doc}
class const GetRegionSslPolicyComputeV1Args({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> region,
  required final pulumi.Input<String> sslPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'region': region,
      'sslPolicy': sslPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      sslPolicy: pulumi.decodeInput(map['sslPolicy'], pulumi.decodeString),
    );
  }
}
