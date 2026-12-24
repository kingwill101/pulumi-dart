// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ruleset_rule_action_parameters.dart';
import 'ruleset_rule_exposed_credential_check.dart';
import 'ruleset_rule_logging.dart';
import 'ruleset_rule_ratelimit.dart';

class const RulesetRule({
  /// The action to perform when the rule matches.
  /// Available values: "block", "challenge", "compress*response", "ddos*dynamic", "execute", "force*connection*close", "js*challenge", "log", "log*custom*field", "managed*challenge", "redirect", "rewrite", "route", "score", "serve*error", "set*cache*control", "set*cache*settings", "set*cache*tags", "set*config", "skip".
  required final pulumi.Input<String> action,

  /// The parameters configuring the rule's action.
  final pulumi.Input<RulesetRuleActionParameters?>? actionParameters,

  /// An informative description of the rule.
  final pulumi.Input<String?>? description,

  /// Whether the rule should be executed.
  final pulumi.Input<bool?>? enabled,

  /// Configuration for exposed credential checking.
  final pulumi.Input<RulesetRuleExposedCredentialCheck?>?
  exposedCredentialCheck,

  /// The expression defining which traffic will match the rule.
  required final pulumi.Input<String> expression,

  /// The unique ID of the rule.
  final pulumi.Input<String?>? id,

  /// An object configuring the rule's logging behavior.
  final pulumi.Input<RulesetRuleLogging?>? logging,

  /// An object configuring the rule's rate limit behavior.
  final pulumi.Input<RulesetRuleRatelimit?>? ratelimit,

  /// The reference of the rule (the rule's ID by default).
  final pulumi.Input<String?>? ref,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'actionParameters':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParameters,
            Map<String, dynamic>
          >(actionParameters, (value) => value.toMap()),
      'description': ?description,
      'enabled': ?enabled,
      'exposedCredentialCheck':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleExposedCredentialCheck,
            Map<String, dynamic>
          >(exposedCredentialCheck, (value) => value.toMap()),
      'expression': expression,
      'id': ?id,
      'logging':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleLogging,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
      'ratelimit':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleRatelimit,
            Map<String, dynamic>
          >(ratelimit, (value) => value.toMap()),
      'ref': ?ref,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      actionParameters: pulumi.decodeOptionalObjectInput(
        map['actionParameters'],
        RulesetRuleActionParameters.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      exposedCredentialCheck: pulumi.decodeOptionalObjectInput(
        map['exposedCredentialCheck'],
        RulesetRuleExposedCredentialCheck.fromMap,
      ),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      logging: pulumi.decodeOptionalObjectInput(
        map['logging'],
        RulesetRuleLogging.fromMap,
      ),
      ratelimit: pulumi.decodeOptionalObjectInput(
        map['ratelimit'],
        RulesetRuleRatelimit.fromMap,
      ),
      ref: pulumi.decodeOptionalInput(map['ref'], pulumi.decodeString),
    );
  }
}
