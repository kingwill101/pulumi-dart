// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_gameservices_v1beta.dart';
import 'log_config_gameservices_v1beta.dart';
import 'rule_action_gameservices_v1beta.dart';

/// A rule to be applied in a Policy.
class const RuleGameservicesV1beta({
  /// Required
  final pulumi.Input<RuleActionGameservicesV1beta?>? action,

  /// Additional restrictions that must be met. All conditions must pass for the rule to match.
  final pulumi.Input<List<ConditionGameservicesV1beta>?>? conditions,

  /// Human-readable description of the rule.
  final pulumi.Input<String?>? description,

  /// If one or more 'in' clauses are specified, the rule matches if the PRINCIPAL/AUTHORITY_SELECTOR is in at least one of these entries.
  final pulumi.Input<List<String>?>? in_,

  /// The config returned to callers of CheckPolicy for any entries that match the LOG action.
  final pulumi.Input<List<LogConfigGameservicesV1beta>?>? logConfig,

  /// If one or more 'not_in' clauses are specified, the rule matches if the PRINCIPAL/AUTHORITY_SELECTOR is in none of the entries. The format for in and not_in entries can be found at in the Local IAM documentation (see go/local-iam#features).
  final pulumi.Input<List<String>?>? notIn,

  /// A permission is a string of form '..' (e.g., 'storage.buckets.list'). A value of '*' matches all permissions, and a verb part of '*' (e.g., 'storage.buckets.*') matches all verbs.
  final pulumi.Input<List<String>?>? permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            RuleActionGameservicesV1beta,
            String
          >(action, (value) => value.wireValue),
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConditionGameservicesV1beta>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionGameservicesV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'in': ?in_,
      'logConfig':
          ?pulumi.Input.mapOptionalInputValue<
            List<LogConfigGameservicesV1beta>,
            List<Map<String, dynamic>>
          >(
            logConfig,
            (value) =>
                pulumi.Input.encodeList<
                  LogConfigGameservicesV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notIn': ?notIn,
      'permissions': ?permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeEnumOptionalInput(
        map['action'],
        RuleActionGameservicesV1beta.fromValue,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, ConditionGameservicesV1beta.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      in_: pulumi.decodeOptionalInput(
        map['in'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logConfig: pulumi.decodeOptionalInput(
        map['logConfig'],
        (value) =>
            pulumi.decodeObjectList(value, LogConfigGameservicesV1beta.fromMap),
      ),
      notIn: pulumi.decodeOptionalInput(
        map['notIn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
