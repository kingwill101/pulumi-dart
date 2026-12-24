// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'upstream_policy.dart';

/// Virtual repository configuration.
class const VirtualRepositoryConfig({
  /// Policies that configure the upstream artifacts distributed by the Virtual Repository. Upstream policies cannot be set on a standard repository.
  final pulumi.Input<List<UpstreamPolicy>?>? upstreamPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'upstreamPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<UpstreamPolicy>,
            List<Map<String, dynamic>>
          >(
            upstreamPolicies,
            (value) =>
                pulumi.Input.encodeList<UpstreamPolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      upstreamPolicies: pulumi.decodeOptionalInput(
        map['upstreamPolicies'],
        (value) => pulumi.decodeObjectList(value, UpstreamPolicy.fromMap),
      ),
    );
  }
}
