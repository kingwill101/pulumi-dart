// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'io_thub_network_rule_set_ip_rule.dart';

class const IoTHubNetworkRuleSet({
  /// Determines if Network Rule Set is also applied to the BuiltIn EventHub EndPoint of the IotHub. Defaults to `false`.
  final pulumi.Input<bool?>? applyToBuiltinEventhubEndpoint,

  /// Default Action for Network Rule Set. Possible values are `DefaultActionDeny`, `DefaultActionAllow`. Defaults to `DefaultActionDeny`.
  final pulumi.Input<String?>? defaultAction,

  /// One or more `ipRule` blocks as defined below.
  final pulumi.Input<List<IoTHubNetworkRuleSetIpRule>?>? ipRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyToBuiltinEventhubEndpoint': ?applyToBuiltinEventhubEndpoint,
      'defaultAction': ?defaultAction,
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<IoTHubNetworkRuleSetIpRule>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) =>
                pulumi.Input.encodeList<
                  IoTHubNetworkRuleSetIpRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyToBuiltinEventhubEndpoint: pulumi.decodeOptionalInput(
        map['applyToBuiltinEventhubEndpoint'],
        pulumi.decodeBool,
      ),
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) =>
            pulumi.decodeObjectList(value, IoTHubNetworkRuleSetIpRule.fromMap),
      ),
    );
  }
}
