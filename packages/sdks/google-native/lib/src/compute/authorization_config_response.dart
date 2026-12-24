// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rbac_policy_response.dart';

/// [Deprecated] Authorization configuration provides service-level and method-level access control for a service. control for a service.
class const AuthorizationConfigResponse({
  /// List of RbacPolicies.
  required final pulumi.Input<List<RbacPolicyResponse>> policies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policies':
          pulumi.Input.mapInputValue<
            List<RbacPolicyResponse>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  RbacPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policies: pulumi.decodeInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(value, RbacPolicyResponse.fromMap),
      ),
    );
  }
}
