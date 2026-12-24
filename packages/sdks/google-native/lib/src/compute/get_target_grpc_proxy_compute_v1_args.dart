// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_v1_get_target_grpc_proxy_compute_v1_args_doc}
/// Arguments for getTargetGrpcProxy.
/// {@endtemplate}
/// {@macro pulumi_compute_v1_get_target_grpc_proxy_compute_v1_args_doc}
class const GetTargetGrpcProxyComputeV1Args({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> targetGrpcProxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'targetGrpcProxy': targetGrpcProxy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      targetGrpcProxy: pulumi.decodeInput(
        map['targetGrpcProxy'],
        pulumi.decodeString,
      ),
    );
  }
}
