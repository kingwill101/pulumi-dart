// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_target_ssl_proxy_compute_beta_args_doc}
/// Arguments for getTargetSslProxy.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_target_ssl_proxy_compute_beta_args_doc}
class const GetTargetSslProxyComputeBetaArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> targetSslProxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'targetSslProxy': targetSslProxy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      targetSslProxy: pulumi.decodeInput(
        map['targetSslProxy'],
        pulumi.decodeString,
      ),
    );
  }
}
