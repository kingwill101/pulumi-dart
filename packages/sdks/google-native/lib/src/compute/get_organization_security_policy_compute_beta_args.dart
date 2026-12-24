// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_organization_security_policy_compute_beta_args_doc}
/// Arguments for getOrganizationSecurityPolicy.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_organization_security_policy_compute_beta_args_doc}
class const GetOrganizationSecurityPolicyComputeBetaArgs({
  required final pulumi.Input<String> securityPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'securityPolicy': securityPolicy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityPolicy: pulumi.decodeInput(
        map['securityPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
