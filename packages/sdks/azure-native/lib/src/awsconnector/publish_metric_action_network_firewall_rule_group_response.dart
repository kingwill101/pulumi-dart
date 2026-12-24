// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dimension_network_firewall_rule_group_response.dart';

/// Definition of PublishMetricAction
class const PublishMetricActionNetworkFirewallRuleGroupResponse({
  /// Property dimensions
  final pulumi.Input<List<DimensionNetworkFirewallRuleGroupResponse>?>?
  dimensions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DimensionNetworkFirewallRuleGroupResponse>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  DimensionNetworkFirewallRuleGroupResponse,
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
          DimensionNetworkFirewallRuleGroupResponse.fromMap,
        ),
      ),
    );
  }
}
