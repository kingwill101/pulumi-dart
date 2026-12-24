// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'upstream_policy_response.dart';

/// Virtual repository configuration.
class const VirtualRepositoryConfigResponse({
  /// Policies that configure the upstream artifacts distributed by the Virtual Repository. Upstream policies cannot be set on a standard repository.
  required final pulumi.Input<List<UpstreamPolicyResponse>> upstreamPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'upstreamPolicies':
          pulumi.Input.mapInputValue<
            List<UpstreamPolicyResponse>,
            List<Map<String, dynamic>>
          >(
            upstreamPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  UpstreamPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      upstreamPolicies: pulumi.decodeInput(
        map['upstreamPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, UpstreamPolicyResponse.fromMap),
      ),
    );
  }
}
