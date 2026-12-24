// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_virtual_repository_config_upstream_policy.dart';

class const RepositoryVirtualRepositoryConfig({
  /// Policies that configure the upstream artifacts distributed by the Virtual
  /// Repository. Upstream policies cannot be set on a standard repository.
  /// Structure is documented below.
  final pulumi.Input<List<RepositoryVirtualRepositoryConfigUpstreamPolicy>?>?
  upstreamPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'upstreamPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<RepositoryVirtualRepositoryConfigUpstreamPolicy>,
            List<Map<String, dynamic>>
          >(
            upstreamPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  RepositoryVirtualRepositoryConfigUpstreamPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      upstreamPolicies: pulumi.decodeOptionalInput(
        map['upstreamPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          RepositoryVirtualRepositoryConfigUpstreamPolicy.fromMap,
        ),
      ),
    );
  }
}
