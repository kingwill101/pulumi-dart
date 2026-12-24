// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespace_network_rule_set_network_rule.dart';

class const NamespaceNetworkRuleSet({
  /// Specifies the default action for the Network Rule Set. Possible values are `Allow` and `Deny`. Defaults to `Allow`.
  final pulumi.Input<String?>? defaultAction,

  /// One or more IP Addresses, or CIDR Blocks which should be able to access the Service Bus Namespace.
  final pulumi.Input<List<String>?>? ipRules,

  /// One or more `networkRules` blocks as defined below.
  final pulumi.Input<List<NamespaceNetworkRuleSetNetworkRule>?>? networkRules,

  /// Whether to allow traffic over public network. Possible values are `true` and `false`. Defaults to `true`.
  ///
  /// &gt; **Note:** To disable public network access, you must also configure the property `publicNetworkAccessEnabled`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// Are Azure Services that are known and trusted for this resource type are allowed to bypass firewall configuration? See [Trusted Microsoft Services](https://github.com/MicrosoftDocs/azure-docs/blob/master/articles/service-bus-messaging/includes/service-bus-trusted-services.md)
  final pulumi.Input<bool?>? trustedServicesAllowed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': ?defaultAction,
      'ipRules': ?ipRules,
      'networkRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceNetworkRuleSetNetworkRule>,
            List<Map<String, dynamic>>
          >(
            networkRules,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceNetworkRuleSetNetworkRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'trustedServicesAllowed': ?trustedServicesAllowed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkRules: pulumi.decodeOptionalInput(
        map['networkRules'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceNetworkRuleSetNetworkRule.fromMap,
        ),
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      trustedServicesAllowed: pulumi.decodeOptionalInput(
        map['trustedServicesAllowed'],
        pulumi.decodeBool,
      ),
    );
  }
}
