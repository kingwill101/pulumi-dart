// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_authentication_access_policy_response.dart';

/// AuthenticationPolicy of type Open.
class const OpenAuthenticationAccessPoliciesResponse({
  /// Open authentication policies.
  final pulumi.Input<Map<String, OpenAuthenticationAccessPolicyResponse>?>?
  policies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, OpenAuthenticationAccessPolicyResponse>,
            Map<String, Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeMapValues<
                  OpenAuthenticationAccessPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeObjectMap(
          value,
          OpenAuthenticationAccessPolicyResponse.fromMap,
        ),
      ),
    );
  }
}
