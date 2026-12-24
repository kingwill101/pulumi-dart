// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ruleset_rule_action_parameters.dart';
import 'get_ruleset_rule_exposed_credential_check.dart';
import 'get_ruleset_rule_logging.dart';
import 'get_ruleset_rule_ratelimit.dart';

class const GetRulesetRule({
  /// The action to perform when the rule matches.
  /// Available values: "block", "challenge", "compress*response", "ddos*dynamic", "execute", "force*connection*close", "js*challenge", "log", "log*custom*field", "managed*challenge", "redirect", "rewrite", "route", "score", "serve*error", "set*cache*control", "set*cache*settings", "set*cache*tags", "set*config", "skip".
  required final pulumi.Input<String> action,

  /// The parameters configuring the rule's action.
  required final pulumi.Input<GetRulesetRuleActionParameters> actionParameters,

  /// The categories of the rule.
  required final pulumi.Input<List<String>> categories,

  /// An informative description of the rule.
  required final pulumi.Input<String> description,

  /// Whether the rule should be executed.
  required final pulumi.Input<bool> enabled,

  /// Configuration for exposed credential checking.
  required final pulumi.Input<GetRulesetRuleExposedCredentialCheck>
  exposedCredentialCheck,

  /// The expression defining which traffic will match the rule.
  required final pulumi.Input<String> expression,

  /// The unique ID of the rule.
  required final pulumi.Input<String> id,

  /// An object configuring the rule's logging behavior.
  required final pulumi.Input<GetRulesetRuleLogging> logging,

  /// An object configuring the rule's rate limit behavior.
  required final pulumi.Input<GetRulesetRuleRatelimit> ratelimit,

  /// The reference of the rule (the rule's ID by default).
  required final pulumi.Input<String> ref,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'actionParameters':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParameters,
            Map<String, dynamic>
          >(actionParameters, (value) => value.toMap()),
      'categories': categories,
      'description': description,
      'enabled': enabled,
      'exposedCredentialCheck':
          pulumi.Input.mapInputValue<
            GetRulesetRuleExposedCredentialCheck,
            Map<String, dynamic>
          >(exposedCredentialCheck, (value) => value.toMap()),
      'expression': expression,
      'id': id,
      'logging':
          pulumi.Input.mapInputValue<
            GetRulesetRuleLogging,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
      'ratelimit':
          pulumi.Input.mapInputValue<
            GetRulesetRuleRatelimit,
            Map<String, dynamic>
          >(ratelimit, (value) => value.toMap()),
      'ref': ref,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      actionParameters: pulumi.decodeObjectInput(
        map['actionParameters'],
        GetRulesetRuleActionParameters.fromMap,
      ),
      categories: pulumi.decodeInput(
        map['categories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      exposedCredentialCheck: pulumi.decodeObjectInput(
        map['exposedCredentialCheck'],
        GetRulesetRuleExposedCredentialCheck.fromMap,
      ),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      logging: pulumi.decodeObjectInput(
        map['logging'],
        GetRulesetRuleLogging.fromMap,
      ),
      ratelimit: pulumi.decodeObjectInput(
        map['ratelimit'],
        GetRulesetRuleRatelimit.fromMap,
      ),
      ref: pulumi.decodeInput(map['ref'], pulumi.decodeString),
    );
  }
}
