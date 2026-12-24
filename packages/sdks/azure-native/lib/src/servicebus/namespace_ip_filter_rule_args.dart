// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicebus_namespace_ip_filter_rule_args_doc}
/// The set of arguments for NamespaceIpFilterRule.
/// {@endtemplate}
/// {@macro pulumi_servicebus_namespace_ip_filter_rule_args_doc}
class const NamespaceIpFilterRuleArgs({
  /// The IP Filter Action
  final pulumi.Input<dynamic>? action,

  /// IP Filter name
  final pulumi.Input<String?>? filterName,

  /// The IP Filter Rule name.
  final pulumi.Input<String?>? ipFilterRuleName,

  /// IP Mask
  final pulumi.Input<String?>? ipMask,

  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// Name of the Resource group within the Azure subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'filterName': ?filterName,
      'ipFilterRuleName': ?ipFilterRuleName,
      'ipMask': ?ipMask,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], (value) => value),
      filterName: pulumi.decodeOptionalInput(
        map['filterName'],
        pulumi.decodeString,
      ),
      ipFilterRuleName: pulumi.decodeOptionalInput(
        map['ipFilterRuleName'],
        pulumi.decodeString,
      ),
      ipMask: pulumi.decodeOptionalInput(map['ipMask'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
