// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aiservices_network_acls_virtual_network_rule.dart';

class const AIServicesNetworkAcls({
  /// Whether to allow trusted Azure Services to access the service. Possible values are `None` and `AzureServices`. Defaults to `AzureServices`.
  final pulumi.Input<String?>? bypass,

  /// The Default Action to use when no rules match from `ipRules` / `virtualNetworkRules`. Possible values are `Allow` and `Deny`.
  required final pulumi.Input<String> defaultAction,

  /// One or more IP Addresses, or CIDR Blocks which should be able to access the AI Services Account.
  final pulumi.Input<List<String>?>? ipRules,

  /// A `virtualNetworkRules` block as defined below.
  final pulumi.Input<List<AIServicesNetworkAclsVirtualNetworkRule>?>?
  virtualNetworkRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypass': ?bypass,
      'defaultAction': defaultAction,
      'ipRules': ?ipRules,
      'virtualNetworkRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AIServicesNetworkAclsVirtualNetworkRule>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkRules,
            (value) =>
                pulumi.Input.encodeList<
                  AIServicesNetworkAclsVirtualNetworkRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypass: pulumi.decodeOptionalInput(map['bypass'], pulumi.decodeString),
      defaultAction: pulumi.decodeInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualNetworkRules: pulumi.decodeOptionalInput(
        map['virtualNetworkRules'],
        (value) => pulumi.decodeObjectList(
          value,
          AIServicesNetworkAclsVirtualNetworkRule.fromMap,
        ),
      ),
    );
  }
}
