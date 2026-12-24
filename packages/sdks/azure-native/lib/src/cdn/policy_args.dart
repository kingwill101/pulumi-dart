// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_rule_list.dart';
import 'managed_rule_set_list.dart';
import 'policy_settings.dart';
import 'rate_limit_rule_list.dart';
import 'sku.dart';

/// {@template pulumi_cdn_policy_args_doc}
/// The set of arguments for Policy.
/// {@endtemplate}
/// {@macro pulumi_cdn_policy_args_doc}
class const PolicyArgs({
  /// Describes custom rules inside the policy.
  final pulumi.Input<CustomRuleList?>? customRules,

  /// Key-Value pair representing additional properties for Web Application Firewall policy.
  final pulumi.Input<Map<String, String>?>? extendedProperties,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Describes managed rules inside the policy.
  final pulumi.Input<ManagedRuleSetList?>? managedRules,

  /// The name of the CdnWebApplicationFirewallPolicy.
  final pulumi.Input<String?>? policyName,

  /// Describes  policySettings for policy
  final pulumi.Input<PolicySettings?>? policySettings,

  /// Describes rate limit rules inside the policy.
  final pulumi.Input<RateLimitRuleList?>? rateLimitRules,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The pricing tier (defines a CDN provider, feature list and rate) of the CdnWebApplicationFirewallPolicy.
  required final pulumi.Input<Sku> sku,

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
      'extendedProperties': ?extendedProperties,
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
      'rateLimitRules':
          ?pulumi.Input.mapOptionalInputValue<
            RateLimitRuleList,
            Map<String, dynamic>
          >(rateLimitRules, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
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
      extendedProperties: pulumi.decodeOptionalInput(
        map['extendedProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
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
      rateLimitRules: pulumi.decodeOptionalObjectInput(
        map['rateLimitRules'],
        RateLimitRuleList.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
