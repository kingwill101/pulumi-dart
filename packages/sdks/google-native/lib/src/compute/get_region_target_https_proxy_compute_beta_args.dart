// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_region_target_https_proxy_compute_beta_args_doc}
/// Arguments for getRegionTargetHttpsProxy.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_region_target_https_proxy_compute_beta_args_doc}
class const GetRegionTargetHttpsProxyComputeBetaArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> region,
  required final pulumi.Input<String> targetHttpsProxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'region': region,
      'targetHttpsProxy': targetHttpsProxy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      targetHttpsProxy: pulumi.decodeInput(
        map['targetHttpsProxy'],
        pulumi.decodeString,
      ),
    );
  }
}
