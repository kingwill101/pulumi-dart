// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_network_rules_private_link_access_rule.dart';

/// {@template pulumi_storage_account_network_rules_account_network_rules_args_doc}
/// The set of arguments for AccountNetworkRules.
/// {@endtemplate}
/// {@macro pulumi_storage_account_network_rules_account_network_rules_args_doc}
class const AccountNetworkRulesArgs({
  /// Specifies whether traffic is bypassed for Logging/Metrics/AzureServices. Valid options are any combination of `Logging`, `Metrics`, `AzureServices`, or `None`. Defaults to `["AzureServices"]`.
  ///
  /// &gt; **Note:** User has to explicitly set `bypass` to empty slice (`[]`) to remove it.
  final pulumi.Input<List<String>?>? bypasses,

  /// Specifies the default action of allow or deny when no other rules match. Valid options are `Deny` or `Allow`.
  required final pulumi.Input<String> defaultAction,

  /// List of public IP or IP ranges in CIDR Format. Only IPv4 addresses are allowed. Private IP address ranges (as defined in [RFC 1918](https://tools.ietf.org/html/rfc1918#section-3)) are not allowed.
  ///
  /// &gt; **Note:** Small address ranges using "/31" or "/32" prefix sizes are not supported. These ranges should be configured using individual IP address rules without prefix specified.
  ///
  /// &gt; **Note:** IP network rules have no effect on requests originating from the same Azure region as the storage account. Use Virtual network rules to allow same-region requests. Services deployed in the same region as the storage account use private Azure IP addresses for communication. Thus, you cannot restrict access to specific Azure services based on their public outbound IP address range.
  ///
  /// &gt; **Note:** User has to explicitly set `ipRules` to empty slice (`[]`) to remove it.
  final pulumi.Input<List<String>?>? ipRules,

  /// One or more `privateLinkAccess` block as defined below.
  final pulumi.Input<List<AccountNetworkRulesPrivateLinkAccessRule>?>?
  privateLinkAccessRules,

  /// Specifies the ID of the storage account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageAccountId,

  /// A list of virtual network subnet ids to secure the storage account.
  ///
  /// &gt; **Note:** User has to explicitly set `virtualNetworkSubnetIds` to empty slice (`[]`) to remove it.
  final pulumi.Input<List<String>?>? virtualNetworkSubnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypasses': ?bypasses,
      'defaultAction': defaultAction,
      'ipRules': ?ipRules,
      'privateLinkAccessRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountNetworkRulesPrivateLinkAccessRule>,
            List<Map<String, dynamic>>
          >(
            privateLinkAccessRules,
            (value) =>
                pulumi.Input.encodeList<
                  AccountNetworkRulesPrivateLinkAccessRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageAccountId': storageAccountId,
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
      privateLinkAccessRules: pulumi.decodeOptionalInput(
        map['privateLinkAccessRules'],
        (value) => pulumi.decodeObjectList(
          value,
          AccountNetworkRulesPrivateLinkAccessRule.fromMap,
        ),
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      virtualNetworkSubnetIds: pulumi.decodeOptionalInput(
        map['virtualNetworkSubnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
