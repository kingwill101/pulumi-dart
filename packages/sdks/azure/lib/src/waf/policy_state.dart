// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_custom_rule.dart';
import 'policy_managed_rules.dart';
import 'policy_policy_settings.dart';

/// Input properties used for looking up and filtering Policy resources.
class const PolicyState({
  /// One or more `customRules` blocks as defined below.
  final pulumi.Input<List<PolicyCustomRule>?>? customRules,

  /// A list of HTTP Listener IDs from an `azure.network.ApplicationGateway`.
  final pulumi.Input<List<String>?>? httpListenerIds,

  /// Resource location. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `managedRules` blocks as defined below.
  final pulumi.Input<PolicyManagedRules?>? managedRules,

  /// The name of the policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A list of URL Path Map Path Rule IDs from an `azure.network.ApplicationGateway`.
  final pulumi.Input<List<String>?>? pathBasedRuleIds,

  /// A `policySettings` block as defined below.
  final pulumi.Input<PolicyPolicySettings?>? policySettings,

  /// The name of the resource group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags to assign to the Web Application Firewall Policy.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyCustomRule>,
            List<Map<String, dynamic>>
          >(
            customRules,
            (value) =>
                pulumi.Input.encodeList<PolicyCustomRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'httpListenerIds': ?httpListenerIds,
      'location': ?location,
      'managedRules':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyManagedRules,
            Map<String, dynamic>
          >(managedRules, (value) => value.toMap()),
      'name': ?name,
      'pathBasedRuleIds': ?pathBasedRuleIds,
      'policySettings':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyPolicySettings,
            Map<String, dynamic>
          >(policySettings, (value) => value.toMap()),
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRules: pulumi.decodeOptionalInput(
        map['customRules'],
        (value) => pulumi.decodeObjectList(value, PolicyCustomRule.fromMap),
      ),
      httpListenerIds: pulumi.decodeOptionalInput(
        map['httpListenerIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedRules: pulumi.decodeOptionalObjectInput(
        map['managedRules'],
        PolicyManagedRules.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pathBasedRuleIds: pulumi.decodeOptionalInput(
        map['pathBasedRuleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      policySettings: pulumi.decodeOptionalObjectInput(
        map['policySettings'],
        PolicyPolicySettings.fromMap,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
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
