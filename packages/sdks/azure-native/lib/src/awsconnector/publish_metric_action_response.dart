// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dimension_network_firewall_firewall_policy_response.dart';

/// Definition of PublishMetricAction
class const PublishMetricActionResponse({
  /// Property dimensions
  final pulumi.Input<List<DimensionNetworkFirewallFirewallPolicyResponse>?>?
  dimensions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DimensionNetworkFirewallFirewallPolicyResponse>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  DimensionNetworkFirewallFirewallPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          DimensionNetworkFirewallFirewallPolicyResponse.fromMap,
        ),
      ),
    );
  }
}
