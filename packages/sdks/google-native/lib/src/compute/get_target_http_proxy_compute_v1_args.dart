// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_v1_get_target_http_proxy_compute_v1_args_doc}
/// Arguments for getTargetHttpProxy.
/// {@endtemplate}
/// {@macro pulumi_compute_v1_get_target_http_proxy_compute_v1_args_doc}
class const GetTargetHttpProxyComputeV1Args({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> targetHttpProxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'targetHttpProxy': targetHttpProxy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      targetHttpProxy: pulumi.decodeInput(
        map['targetHttpProxy'],
        pulumi.decodeString,
      ),
    );
  }
}
