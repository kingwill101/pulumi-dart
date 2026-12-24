// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_policy_expiration.dart';
import 'get_zero_trust_gateway_policy_filter.dart';
import 'get_zero_trust_gateway_policy_rule_settings.dart';
import 'get_zero_trust_gateway_policy_schedule.dart';

/// Result data returned by getZeroTrustGatewayPolicy.
class const GetZeroTrustGatewayPolicyResult({
  /// Specify the Cloudflare account identifier.
  final String? accountId,

  /// Specify the action to perform when the associated traffic, identity, and device posture expressions either absent or evaluate to `true`.
  /// Available values: "on", "off", "allow", "block", "scan", "noscan", "safesearch", "ytrestricted", "isolate", "noisolate", "override", "l4Override", "egress", "resolve", "quarantine", "redirect", "forward".
  final String? action,
  final String? createdAt,

  /// Indicate the date of deletion, if any.
  final String? deletedAt,

  /// Specify the rule description.
  final String? description,

  /// Specify the wirefilter expression used for device posture check. The API automatically formats and sanitizes expressions before storing them. To prevent Terraform state drift, use the formatted expression returned in the API response.
  final String? devicePosture,

  /// Specify whether the rule is enabled.
  final bool? enabled,

  /// Defines the expiration time stamp and default duration of a DNS policy. Takes precedence over the policy's `schedule` configuration, if any. This does not apply to HTTP or network policies. Settable only for `dns` rules.
  final GetZeroTrustGatewayPolicyExpiration? expiration,
  final GetZeroTrustGatewayPolicyFilter? filter,

  /// Specify the protocol or layer to evaluate the traffic, identity, and device posture expressions. Can only contain a single value.
  final List<String>? filters,

  /// Identify the API resource with a UUID.
  final String? id,

  /// Specify the wirefilter expression used for identity matching. The API automatically formats and sanitizes expressions before storing them. To prevent Terraform state drift, use the formatted expression returned in the API response.
  final String? identity,

  /// Specify the rule name.
  final String? name,

  /// Set the order of your rules. Lower values indicate higher precedence. At each processing phase, evaluate applicable rules in ascending order of this value. Refer to Order of enforcement to manage precedence via Terraform.
  final int? precedence,

  /// Indicate that this rule is shared via the Orgs API and read only.
  final bool? readOnly,

  /// Identify the API resource with a UUID.
  final String? ruleId,

  /// Defines settings for this rule. Settings apply only to specific rule types and must use compatible selectors. If Terraform detects drift, confirm the setting supports your rule type and check whether the API modifies the value. Use API-returned values in your configuration to prevent drift.
  final GetZeroTrustGatewayPolicyRuleSettings? ruleSettings,

  /// Defines the schedule for activating DNS policies. Settable only for `dns` and `dnsResolver` rules.
  final GetZeroTrustGatewayPolicySchedule? schedule,

  /// Indicate that this rule is sharable via the Orgs API.
  final bool? sharable,

  /// Provide the account tag of the account that created the rule.
  final String? sourceAccount,

  /// Specify the wirefilter expression used for traffic matching. The API automatically formats and sanitizes expressions before storing them. To prevent Terraform state drift, use the formatted expression returned in the API response.
  final String? traffic,
  final String? updatedAt,

  /// Indicate the version number of the rule(read-only).
  final int? version,

  /// Indicate a warning for a misconfigured rule, if any.
  final String? warningStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'action': ?action,
      'createdAt': ?createdAt,
      'deletedAt': ?deletedAt,
      'description': ?description,
      'devicePosture': ?devicePosture,
      'enabled': ?enabled,
      'expiration': ?expiration?.toMap(),
      'filter': ?filter?.toMap(),
      'filters': ?filters,
      'id': ?id,
      'identity': ?identity,
      'name': ?name,
      'precedence': ?precedence,
      'readOnly': ?readOnly,
      'ruleId': ?ruleId,
      'ruleSettings': ?ruleSettings?.toMap(),
      'schedule': ?schedule?.toMap(),
      'sharable': ?sharable,
      'sourceAccount': ?sourceAccount,
      'traffic': ?traffic,
      'updatedAt': ?updatedAt,
      'version': ?version,
      'warningStatus': ?warningStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      action: pulumi.decodeOptional(map['action'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      deletedAt: pulumi.decodeOptional(map['deletedAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      devicePosture: pulumi.decodeOptional(
        map['devicePosture'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      expiration: pulumi.decodeNullableObject(
        map['expiration'],
        GetZeroTrustGatewayPolicyExpiration.fromMap,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustGatewayPolicyFilter.fromMap,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptional(map['identity'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      precedence: pulumi.decodeOptional(map['precedence'], pulumi.decodeInt),
      readOnly: pulumi.decodeOptional(map['readOnly'], pulumi.decodeBool),
      ruleId: pulumi.decodeOptional(map['ruleId'], pulumi.decodeString),
      ruleSettings: pulumi.decodeNullableObject(
        map['ruleSettings'],
        GetZeroTrustGatewayPolicyRuleSettings.fromMap,
      ),
      schedule: pulumi.decodeNullableObject(
        map['schedule'],
        GetZeroTrustGatewayPolicySchedule.fromMap,
      ),
      sharable: pulumi.decodeOptional(map['sharable'], pulumi.decodeBool),
      sourceAccount: pulumi.decodeOptional(
        map['sourceAccount'],
        pulumi.decodeString,
      ),
      traffic: pulumi.decodeOptional(map['traffic'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
      warningStatus: pulumi.decodeOptional(
        map['warningStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
