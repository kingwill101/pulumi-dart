// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_target_https_proxy_compute_beta_args_doc}
/// Arguments for getTargetHttpsProxy.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_target_https_proxy_compute_beta_args_doc}
class const GetTargetHttpsProxyComputeBetaArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> targetHttpsProxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'targetHttpsProxy': targetHttpsProxy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      targetHttpsProxy: pulumi.decodeInput(
        map['targetHttpsProxy'],
        pulumi.decodeString,
      ),
    );
  }
}
