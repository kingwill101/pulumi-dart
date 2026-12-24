// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_action.dart';
import 'iprule.dart';
import 'resource_access_rule.dart';
import 'virtual_network_rule.dart';

/// Network rule set
class NetworkRuleSet {
  /// Specifies whether traffic is bypassed for Logging/Metrics/AzureServices. Possible values are any combination of Logging|Metrics|AzureServices (For example, "Logging, Metrics"), or None to bypass none of those traffics.
  final pulumi.Input<dynamic>? bypass;

  /// Specifies the default action of allow or deny when no other rules match.
  final pulumi.Input<DefaultAction> defaultAction;

  /// Sets the IP ACL rules
  final pulumi.Input<List<IPRule>?>? ipRules;

  /// Sets the resource access rules
  final pulumi.Input<List<ResourceAccessRule>?>? resourceAccessRules;

  /// Sets the virtual network rules
  final pulumi.Input<List<VirtualNetworkRule>?>? virtualNetworkRules;

  /// Creates a new [NetworkRuleSet].
  /// [bypass] Specifies whether traffic is bypassed for Logging/Metrics/AzureServices. Possible values are any combination of Logging|Metrics|AzureServices (For example, "Logging, Metrics"), or None to bypass none of those traffics.
  /// [defaultAction] Specifies the default action of allow or deny when no other rules match.
  /// [ipRules] Sets the IP ACL rules
  /// [resourceAccessRules] Sets the resource access rules
  /// [virtualNetworkRules] Sets the virtual network rules
  new({
    pulumi.Input<dynamic>? bypass,
    pulumi.Input<DefaultAction>? defaultAction,
    this.ipRules,
    this.resourceAccessRules,
    this.virtualNetworkRules,
  }) : bypass = bypass ?? pulumi.Input.fromValue('AzureServices'),
       defaultAction =
           defaultAction ??
           pulumi.Input.fromValue(DefaultAction.fromValue('Allow'));

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypass': ?bypass,
      'defaultAction': pulumi.Input.mapInputValue<DefaultAction, String>(
        defaultAction,
        (value) => value.wireValue,
      ),
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPRule>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) => pulumi.Input.encodeList<IPRule, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'resourceAccessRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceAccessRule>,
            List<Map<String, dynamic>>
          >(
            resourceAccessRules,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceAccessRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualNetworkRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkRule>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkRules,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypass: pulumi.decodeOptionalInput(map['bypass'], (value) => value),
      defaultAction: pulumi.decodeEnumInput(
        map['defaultAction'],
        DefaultAction.fromValue,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(value, IPRule.fromMap),
      ),
      resourceAccessRules: pulumi.decodeOptionalInput(
        map['resourceAccessRules'],
        (value) => pulumi.decodeObjectList(value, ResourceAccessRule.fromMap),
      ),
      virtualNetworkRules: pulumi.decodeOptionalInput(
        map['virtualNetworkRules'],
        (value) => pulumi.decodeObjectList(value, VirtualNetworkRule.fromMap),
      ),
    );
  }
}
