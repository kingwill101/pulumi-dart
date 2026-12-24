// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_rule_set_ip_rule.dart';

/// Network Rule Set Properties of IotHub
class NetworkRuleSetProperties {
  /// If True, then Network Rule Set is also applied to BuiltIn EventHub EndPoint of IotHub
  final pulumi.Input<bool> applyToBuiltInEventHubEndpoint;

  /// Default Action for Network Rule Set
  final pulumi.Input<dynamic>? defaultAction;

  /// List of IP Rules
  final pulumi.Input<List<NetworkRuleSetIpRule>> ipRules;

  /// Creates a new [NetworkRuleSetProperties].
  /// [applyToBuiltInEventHubEndpoint] If True, then Network Rule Set is also applied to BuiltIn EventHub EndPoint of IotHub
  /// [defaultAction] Default Action for Network Rule Set
  /// [ipRules] List of IP Rules
  new({
    required this.applyToBuiltInEventHubEndpoint,
    pulumi.Input<dynamic>? defaultAction,
    required this.ipRules,
  }) : defaultAction = defaultAction ?? pulumi.Input.fromValue('Deny');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyToBuiltInEventHubEndpoint': applyToBuiltInEventHubEndpoint,
      'defaultAction': ?defaultAction,
      'ipRules':
          pulumi.Input.mapInputValue<
            List<NetworkRuleSetIpRule>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkRuleSetIpRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyToBuiltInEventHubEndpoint: pulumi.decodeInput(
        map['applyToBuiltInEventHubEndpoint'],
        pulumi.decodeBool,
      ),
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        (value) => value,
      ),
      ipRules: pulumi.decodeInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(value, NetworkRuleSetIpRule.fromMap),
      ),
    );
  }
}
