// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_rule_list.dart';
import 'managed_rule_set_list.dart';
import 'policy_settings.dart';
import 'sku.dart';

/// {@template pulumi_frontdoor_policy_args_doc}
/// The set of arguments for Policy.
/// {@endtemplate}
/// {@macro pulumi_frontdoor_policy_args_doc}
class const PolicyArgs({
  /// Describes custom rules inside the policy.
  final pulumi.Input<CustomRuleList?>? customRules,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Describes managed rules inside the policy.
  final pulumi.Input<ManagedRuleSetList?>? managedRules,

  /// The name of the Web Application Firewall Policy.
  final pulumi.Input<String?>? policyName,

  /// Describes settings for the policy.
  final pulumi.Input<PolicySettings?>? policySettings,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The pricing tier of web application firewall policy. Defaults to Classic_AzureFrontDoor if not specified.
  final pulumi.Input<Sku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRules':
          ?pulumi.Input.mapOptionalInputValue<
            CustomRuleList,
            Map<String, dynamic>
          >(customRules, (value) => value.toMap()),
      'location': ?location,
      'managedRules':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedRuleSetList,
            Map<String, dynamic>
          >(managedRules, (value) => value.toMap()),
      'policyName': ?policyName,
      'policySettings':
          ?pulumi.Input.mapOptionalInputValue<
            PolicySettings,
            Map<String, dynamic>
          >(policySettings, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRules: pulumi.decodeOptionalObjectInput(
        map['customRules'],
        CustomRuleList.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedRules: pulumi.decodeOptionalObjectInput(
        map['managedRules'],
        ManagedRuleSetList.fromMap,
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
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
