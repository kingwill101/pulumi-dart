// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_rules_definition.dart';
import 'policy_settings.dart';
import 'web_application_firewall_custom_rule.dart';

/// {@template pulumi_network_web_application_firewall_policy_args_doc}
/// The set of arguments for WebApplicationFirewallPolicy.
/// {@endtemplate}
/// {@macro pulumi_network_web_application_firewall_policy_args_doc}
class const WebApplicationFirewallPolicyArgs({
  /// The custom rules inside the policy.
  final pulumi.Input<List<WebApplicationFirewallCustomRule>?>? customRules,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Describes the managedRules structure.
  required final pulumi.Input<ManagedRulesDefinition> managedRules,

  /// The name of the policy.
  final pulumi.Input<String?>? policyName,

  /// The PolicySettings for policy.
  final pulumi.Input<PolicySettings?>? policySettings,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebApplicationFirewallCustomRule>,
            List<Map<String, dynamic>>
          >(
            customRules,
            (value) =>
                pulumi.Input.encodeList<
                  WebApplicationFirewallCustomRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'location': ?location,
      'managedRules':
          pulumi.Input.mapInputValue<
            ManagedRulesDefinition,
            Map<String, dynamic>
          >(managedRules, (value) => value.toMap()),
      'policyName': ?policyName,
      'policySettings':
          ?pulumi.Input.mapOptionalInputValue<
            PolicySettings,
            Map<String, dynamic>
          >(policySettings, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRules: pulumi.decodeOptionalInput(
        map['customRules'],
        (value) => pulumi.decodeObjectList(
          value,
          WebApplicationFirewallCustomRule.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedRules: pulumi.decodeObjectInput(
        map['managedRules'],
        ManagedRulesDefinition.fromMap,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      policySettings: pulumi.decodeOptionalObjectInput(
        map['policySettings'],
        PolicySettings.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
