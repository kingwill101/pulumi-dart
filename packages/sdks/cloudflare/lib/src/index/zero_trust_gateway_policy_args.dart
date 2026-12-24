// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_gateway_policy_expiration.dart';
import 'zero_trust_gateway_policy_rule_settings.dart';
import 'zero_trust_gateway_policy_schedule.dart';

/// {@template pulumi_index_zero_trust_gateway_policy_zero_trust_gateway_policy_args_doc}
/// The set of arguments for ZeroTrustGatewayPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_gateway_policy_zero_trust_gateway_policy_args_doc}
class const ZeroTrustGatewayPolicyArgs({
  /// Specify the Cloudflare account identifier.
  required final pulumi.Input<String> accountId,

  /// Specify the action to perform when the associated traffic, identity, and device posture expressions either absent or evaluate to `true`.
  /// Available values: "on", "off", "allow", "block", "scan", "noscan", "safesearch", "ytrestricted", "isolate", "noisolate", "override", "l4Override", "egress", "resolve", "quarantine", "redirect", "forward".
  required final pulumi.Input<String> action,

  /// Specify the rule description.
  final pulumi.Input<String?>? description,

  /// Specify the wirefilter expression used for device posture check. The API automatically formats and sanitizes expressions before storing them. To prevent Terraform state drift, use the formatted expression returned in the API response.
  final pulumi.Input<String?>? devicePosture,

  /// Specify whether the rule is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Defines the expiration time stamp and default duration of a DNS policy. Takes precedence over the policy's `schedule` configuration, if any. This does not apply to HTTP or network policies. Settable only for `dns` rules.
  final pulumi.Input<ZeroTrustGatewayPolicyExpiration?>? expiration,

  /// Specify the protocol or layer to evaluate the traffic, identity, and device posture expressions. Can only contain a single value.
  final pulumi.Input<List<String>?>? filters,

  /// Specify the wirefilter expression used for identity matching. The API automatically formats and sanitizes expressions before storing them. To prevent Terraform state drift, use the formatted expression returned in the API response.
  final pulumi.Input<String?>? identity,

  /// Specify the rule name.
  required final pulumi.Input<String> name,

  /// Set the order of your rules. Lower values indicate higher precedence. At each processing phase, evaluate applicable rules in ascending order of this value. Refer to Order of enforcement to manage precedence via Terraform.
  final pulumi.Input<int?>? precedence,

  /// Defines settings for this rule. Settings apply only to specific rule types and must use compatible selectors. If Terraform detects drift, confirm the setting supports your rule type and check whether the API modifies the value. Use API-returned values in your configuration to prevent drift.
  final pulumi.Input<ZeroTrustGatewayPolicyRuleSettings?>? ruleSettings,

  /// Defines the schedule for activating DNS policies. Settable only for `dns` and `dnsResolver` rules.
  final pulumi.Input<ZeroTrustGatewayPolicySchedule?>? schedule,

  /// Specify the wirefilter expression used for traffic matching. The API automatically formats and sanitizes expressions before storing them. To prevent Terraform state drift, use the formatted expression returned in the API response.
  final pulumi.Input<String?>? traffic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'action': action,
      'description': ?description,
      'devicePosture': ?devicePosture,
      'enabled': ?enabled,
      'expiration':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewayPolicyExpiration,
            Map<String, dynamic>
          >(expiration, (value) => value.toMap()),
      'filters': ?filters,
      'identity': ?identity,
      'name': name,
      'precedence': ?precedence,
      'ruleSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewayPolicyRuleSettings,
            Map<String, dynamic>
          >(ruleSettings, (value) => value.toMap()),
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewayPolicySchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'traffic': ?traffic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      devicePosture: pulumi.decodeOptionalInput(
        map['devicePosture'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expiration: pulumi.decodeOptionalObjectInput(
        map['expiration'],
        ZeroTrustGatewayPolicyExpiration.fromMap,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      precedence: pulumi.decodeOptionalInput(
        map['precedence'],
        pulumi.decodeInt,
      ),
      ruleSettings: pulumi.decodeOptionalObjectInput(
        map['ruleSettings'],
        ZeroTrustGatewayPolicyRuleSettings.fromMap,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        ZeroTrustGatewayPolicySchedule.fromMap,
      ),
      traffic: pulumi.decodeOptionalInput(map['traffic'], pulumi.decodeString),
    );
  }
}
