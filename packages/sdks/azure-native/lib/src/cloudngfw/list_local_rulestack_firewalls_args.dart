// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_list_local_rulestack_firewalls_args_doc}
/// Arguments for listLocalRulestackFirewalls.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_list_local_rulestack_firewalls_args_doc}
class const ListLocalRulestackFirewallsArgs({
  /// LocalRulestack resource name
  required final pulumi.Input<String> localRulestackName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localRulestackName': localRulestackName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localRulestackName: pulumi.decodeInput(
        map['localRulestackName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
