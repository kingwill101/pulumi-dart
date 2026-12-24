// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_items.dart';
import 'order_by.dart';

/// {@template pulumi_network_list_firewall_policy_idps_signature_args_doc}
/// Arguments for listFirewallPolicyIdpsSignature.
/// {@endtemplate}
/// {@macro pulumi_network_list_firewall_policy_idps_signature_args_doc}
class const ListFirewallPolicyIdpsSignatureArgs({
  /// Contain all filters names and values
  final pulumi.Input<List<FilterItems>?>? filters,

  /// The name of the Firewall Policy.
  required final pulumi.Input<String> firewallPolicyName,

  /// Column to sort response by
  final pulumi.Input<OrderBy?>? orderBy,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The number of the results to return in each page
  final pulumi.Input<int?>? resultsPerPage,

  /// Search term in all columns
  final pulumi.Input<String?>? search,

  /// The number of records matching the filter to skip
  final pulumi.Input<int?>? skip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilterItems>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<FilterItems, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'firewallPolicyName': firewallPolicyName,
      'orderBy':
          ?pulumi.Input.mapOptionalInputValue<OrderBy, Map<String, dynamic>>(
            orderBy,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'resultsPerPage': ?resultsPerPage,
      'search': ?search,
      'skip': ?skip,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, FilterItems.fromMap),
      ),
      firewallPolicyName: pulumi.decodeInput(
        map['firewallPolicyName'],
        pulumi.decodeString,
      ),
      orderBy: pulumi.decodeOptionalObjectInput(
        map['orderBy'],
        OrderBy.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resultsPerPage: pulumi.decodeOptionalInput(
        map['resultsPerPage'],
        pulumi.decodeInt,
      ),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
      skip: pulumi.decodeOptionalInput(map['skip'], pulumi.decodeInt),
    );
  }
}
