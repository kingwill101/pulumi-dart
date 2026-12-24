// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_target_tcp_proxy_compute_beta_args_doc}
/// Arguments for getTargetTcpProxy.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_target_tcp_proxy_compute_beta_args_doc}
class const GetTargetTcpProxyComputeBetaArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> targetTcpProxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'targetTcpProxy': targetTcpProxy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      targetTcpProxy: pulumi.decodeInput(
        map['targetTcpProxy'],
        pulumi.decodeString,
      ),
    );
  }
}
