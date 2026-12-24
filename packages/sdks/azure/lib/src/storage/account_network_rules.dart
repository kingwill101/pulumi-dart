// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_network_rules_private_link_access.dart';

class const AccountNetworkRules({
  /// Specifies whether traffic is bypassed for Logging/Metrics/AzureServices. Valid options are any combination of `Logging`, `Metrics`, `AzureServices`, or `None`.
  final pulumi.Input<List<String>?>? bypasses,

  /// Specifies the default action of allow or deny when no other rules match. Valid options are `Deny` or `Allow`.
  required final pulumi.Input<String> defaultAction,

  /// List of public IP or IP ranges in CIDR Format. Only IPv4 addresses are allowed. /31 CIDRs, /32 CIDRs, and Private IP address ranges (as defined in [RFC 1918](https://tools.ietf.org/html/rfc1918#section-3)), are not allowed.
  final pulumi.Input<List<String>?>? ipRules,

  /// One or more `privateLinkAccess` block as defined below.
  ///
  /// &gt; **Note:** If specifying `networkRules`, one of either `ipRules` or `virtualNetworkSubnetIds` must be specified and `defaultAction` must be set to `Deny`.
  ///
  /// &gt; **Note:** Network Rules can be defined either directly on the `azure.storage.Account` resource, or using the `azure.storage.AccountNetworkRules` resource - but the two cannot be used together. If both are used against the same Storage Account, spurious changes will occur. When managing Network Rules using this resource, to change from a `defaultAction` of `Deny` to `Allow` requires defining, rather than removing, the block.
  ///
  /// &gt; **Note:** The prefix of `ipRules` must be between 0 and 30 and only supports public IP addresses.
  final pulumi.Input<List<AccountNetworkRulesPrivateLinkAccess>?>?
  privateLinkAccesses,

  /// A list of resource ids for subnets.
  final pulumi.Input<List<String>?>? virtualNetworkSubnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypasses': ?bypasses,
      'defaultAction': defaultAction,
      'ipRules': ?ipRules,
      'privateLinkAccesses':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountNetworkRulesPrivateLinkAccess>,
            List<Map<String, dynamic>>
          >(
            privateLinkAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  AccountNetworkRulesPrivateLinkAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualNetworkSubnetIds': ?virtualNetworkSubnetIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypasses: pulumi.decodeOptionalInput(
        map['bypasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultAction: pulumi.decodeInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateLinkAccesses: pulumi.decodeOptionalInput(
        map['privateLinkAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          AccountNetworkRulesPrivateLinkAccess.fromMap,
        ),
      ),
      virtualNetworkSubnetIds: pulumi.decodeOptionalInput(
        map['virtualNetworkSubnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
