// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_network_acl_virtual_network_rule.dart';

class const GetAccountNetworkAcl({
  /// Whether trusted Azure Services are allowed to access the service.
  required final pulumi.Input<String> bypass,

  /// The Default Action to use when no rules match from `ipRules` / `virtualNetworkRules`.
  required final pulumi.Input<String> defaultAction,

  /// One or more IP Addresses, or CIDR Blocks that are able to access the Cognitive Services Account.
  required final pulumi.Input<List<String>> ipRules,

  /// A `virtualNetworkRules` block as defined below.
  required final pulumi.Input<List<GetAccountNetworkAclVirtualNetworkRule>>
  virtualNetworkRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypass': bypass,
      'defaultAction': defaultAction,
      'ipRules': ipRules,
      'virtualNetworkRules':
          pulumi.Input.mapInputValue<
            List<GetAccountNetworkAclVirtualNetworkRule>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetAccountNetworkAclVirtualNetworkRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypass: pulumi.decodeInput(map['bypass'], pulumi.decodeString),
      defaultAction: pulumi.decodeInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      ipRules: pulumi.decodeInput(
        map['ipRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualNetworkRules: pulumi.decodeInput(
        map['virtualNetworkRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountNetworkAclVirtualNetworkRule.fromMap,
        ),
      ),
    );
  }
}
