// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_response_gameservices_v1beta.dart';
import 'log_config_response_gameservices_v1beta.dart';

/// A rule to be applied in a Policy.
class const RuleResponseGameservicesV1beta({
  /// Required
  required final pulumi.Input<String> action,

  /// Additional restrictions that must be met. All conditions must pass for the rule to match.
  required final pulumi.Input<List<ConditionResponseGameservicesV1beta>>
  conditions,

  /// Human-readable description of the rule.
  required final pulumi.Input<String> description,

  /// If one or more 'in' clauses are specified, the rule matches if the PRINCIPAL/AUTHORITY_SELECTOR is in at least one of these entries.
  required final pulumi.Input<List<String>> in_,

  /// The config returned to callers of CheckPolicy for any entries that match the LOG action.
  required final pulumi.Input<List<LogConfigResponseGameservicesV1beta>>
  logConfig,

  /// If one or more 'not_in' clauses are specified, the rule matches if the PRINCIPAL/AUTHORITY_SELECTOR is in none of the entries. The format for in and not_in entries can be found at in the Local IAM documentation (see go/local-iam#features).
  required final pulumi.Input<List<String>> notIn,

  /// A permission is a string of form '..' (e.g., 'storage.buckets.list'). A value of '*' matches all permissions, and a verb part of '*' (e.g., 'storage.buckets.*') matches all verbs.
  required final pulumi.Input<List<String>> permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'conditions':
          pulumi.Input.mapInputValue<
            List<ConditionResponseGameservicesV1beta>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionResponseGameservicesV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': description,
      'in': in_,
      'logConfig':
          pulumi.Input.mapInputValue<
            List<LogConfigResponseGameservicesV1beta>,
            List<Map<String, dynamic>>
          >(
            logConfig,
            (value) =>
                pulumi.Input.encodeList<
                  LogConfigResponseGameservicesV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notIn': notIn,
      'permissions': permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          ConditionResponseGameservicesV1beta.fromMap,
        ),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      in_: pulumi.decodeInput(
        map['in'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logConfig: pulumi.decodeInput(
        map['logConfig'],
        (value) => pulumi.decodeObjectList(
          value,
          LogConfigResponseGameservicesV1beta.fromMap,
        ),
      ),
      notIn: pulumi.decodeInput(
        map['notIn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
