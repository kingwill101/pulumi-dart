// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_repository_virtual_repository_config_upstream_policy.dart';

class const GetRepositoryVirtualRepositoryConfig({
  /// Policies that configure the upstream artifacts distributed by the Virtual
  /// Repository. Upstream policies cannot be set on a standard repository.
  required final pulumi.Input<
    List<GetRepositoryVirtualRepositoryConfigUpstreamPolicy>
  >
  upstreamPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'upstreamPolicies':
          pulumi.Input.mapInputValue<
            List<GetRepositoryVirtualRepositoryConfigUpstreamPolicy>,
            List<Map<String, dynamic>>
          >(
            upstreamPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryVirtualRepositoryConfigUpstreamPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      upstreamPolicies: pulumi.decodeInput(
        map['upstreamPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryVirtualRepositoryConfigUpstreamPolicy.fromMap,
        ),
      ),
    );
  }
}
