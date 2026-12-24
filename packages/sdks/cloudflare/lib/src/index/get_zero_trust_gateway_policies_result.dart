// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_policies_result_expiration.dart';
import 'get_zero_trust_gateway_policies_result_rule_settings.dart';
import 'get_zero_trust_gateway_policies_result_schedule.dart';

class const GetZeroTrustGatewayPoliciesResult({
  /// Specify the action to perform when the associated traffic, identity, and device posture expressions either absent or evaluate to `true`.
  /// Available values: "on", "off", "allow", "block", "scan", "noscan", "safesearch", "ytrestricted", "isolate", "noisolate", "override", "l4Override", "egress", "resolve", "quarantine", "redirect", "forward".
  required final pulumi.Input<String> action,
  required final pulumi.Input<String> createdAt,

  /// Indicate the date of deletion, if any.
  required final pulumi.Input<String> deletedAt,

  /// Specify the rule description.
  required final pulumi.Input<String> description,

  /// Specify the wirefilter expression used for device posture check. The API automatically formats and sanitizes expressions before storing them. To prevent Terraform state drift, use the formatted expression returned in the API response.
  required final pulumi.Input<String> devicePosture,

  /// Specify whether the rule is enabled.
  required final pulumi.Input<bool> enabled,

  /// Defines the expiration time stamp and default duration of a DNS policy. Takes precedence over the policy's `schedule` configuration, if any. This does not apply to HTTP or network policies. Settable only for `dns` rules.
  required final pulumi.Input<GetZeroTrustGatewayPoliciesResultExpiration>
  expiration,

  /// Specify the protocol or layer to evaluate the traffic, identity, and device posture expressions. Can only contain a single value.
  required final pulumi.Input<List<String>> filters,

  /// Identify the API resource with a UUID.
  required final pulumi.Input<String> id,

  /// Specify the wirefilter expression used for identity matching. The API automatically formats and sanitizes expressions before storing them. To prevent Terraform state drift, use the formatted expression returned in the API response.
  required final pulumi.Input<String> identity,

  /// Specify the rule name.
  required final pulumi.Input<String> name,

  /// Set the order of your rules. Lower values indicate higher precedence. At each processing phase, evaluate applicable rules in ascending order of this value. Refer to Order of enforcement to manage precedence via Terraform.
  required final pulumi.Input<int> precedence,

  /// Indicate that this rule is shared via the Orgs API and read only.
  required final pulumi.Input<bool> readOnly,

  /// Defines settings for this rule. Settings apply only to specific rule types and must use compatible selectors. If Terraform detects drift, confirm the setting supports your rule type and check whether the API modifies the value. Use API-returned values in your configuration to prevent drift.
  required final pulumi.Input<GetZeroTrustGatewayPoliciesResultRuleSettings>
  ruleSettings,

  /// Defines the schedule for activating DNS policies. Settable only for `dns` and `dnsResolver` rules.
  required final pulumi.Input<GetZeroTrustGatewayPoliciesResultSchedule>
  schedule,

  /// Indicate that this rule is sharable via the Orgs API.
  required final pulumi.Input<bool> sharable,

  /// Provide the account tag of the account that created the rule.
  required final pulumi.Input<String> sourceAccount,

  /// Specify the wirefilter expression used for traffic matching. The API automatically formats and sanitizes expressions before storing them. To prevent Terraform state drift, use the formatted expression returned in the API response.
  required final pulumi.Input<String> traffic,
  required final pulumi.Input<String> updatedAt,

  /// Indicate the version number of the rule(read-only).
  required final pulumi.Input<int> version,

  /// Indicate a warning for a misconfigured rule, if any.
  required final pulumi.Input<String> warningStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'createdAt': createdAt,
      'deletedAt': deletedAt,
      'description': description,
      'devicePosture': devicePosture,
      'enabled': enabled,
      'expiration':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPoliciesResultExpiration,
            Map<String, dynamic>
          >(expiration, (value) => value.toMap()),
      'filters': filters,
      'id': id,
      'identity': identity,
      'name': name,
      'precedence': precedence,
      'readOnly': readOnly,
      'ruleSettings':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPoliciesResultRuleSettings,
            Map<String, dynamic>
          >(ruleSettings, (value) => value.toMap()),
      'schedule':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewayPoliciesResultSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'sharable': sharable,
      'sourceAccount': sourceAccount,
      'traffic': traffic,
      'updatedAt': updatedAt,
      'version': version,
      'warningStatus': warningStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      deletedAt: pulumi.decodeInput(map['deletedAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      devicePosture: pulumi.decodeInput(
        map['devicePosture'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      expiration: pulumi.decodeObjectInput(
        map['expiration'],
        GetZeroTrustGatewayPoliciesResultExpiration.fromMap,
      ),
      filters: pulumi.decodeInput(
        map['filters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeInput(map['identity'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      precedence: pulumi.decodeInput(map['precedence'], pulumi.decodeInt),
      readOnly: pulumi.decodeInput(map['readOnly'], pulumi.decodeBool),
      ruleSettings: pulumi.decodeObjectInput(
        map['ruleSettings'],
        GetZeroTrustGatewayPoliciesResultRuleSettings.fromMap,
      ),
      schedule: pulumi.decodeObjectInput(
        map['schedule'],
        GetZeroTrustGatewayPoliciesResultSchedule.fromMap,
      ),
      sharable: pulumi.decodeInput(map['sharable'], pulumi.decodeBool),
      sourceAccount: pulumi.decodeInput(
        map['sourceAccount'],
        pulumi.decodeString,
      ),
      traffic: pulumi.decodeInput(map['traffic'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
      warningStatus: pulumi.decodeInput(
        map['warningStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
