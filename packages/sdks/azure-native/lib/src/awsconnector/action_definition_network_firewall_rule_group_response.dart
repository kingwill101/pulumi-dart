// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'publish_metric_action_network_firewall_rule_group_response.dart';

/// Definition of ActionDefinition
class const ActionDefinitionNetworkFirewallRuleGroupResponse({
  /// Property publishMetricAction
  final pulumi.Input<PublishMetricActionNetworkFirewallRuleGroupResponse?>?
  publishMetricAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publishMetricAction':
          ?pulumi.Input.mapOptionalInputValue<
            PublishMetricActionNetworkFirewallRuleGroupResponse,
            Map<String, dynamic>
          >(publishMetricAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publishMetricAction: pulumi.decodeOptionalObjectInput(
        map['publishMetricAction'],
        PublishMetricActionNetworkFirewallRuleGroupResponse.fromMap,
      ),
    );
  }
}
