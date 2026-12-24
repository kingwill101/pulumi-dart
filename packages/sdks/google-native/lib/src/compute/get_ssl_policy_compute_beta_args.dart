// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_ssl_policy_compute_beta_args_doc}
/// Arguments for getSslPolicy.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_ssl_policy_compute_beta_args_doc}
class const GetSslPolicyComputeBetaArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> sslPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'sslPolicy': sslPolicy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sslPolicy: pulumi.decodeInput(map['sslPolicy'], pulumi.decodeString),
    );
  }
}
