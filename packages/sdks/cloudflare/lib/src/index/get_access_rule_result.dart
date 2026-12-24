// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_access_rule_configuration.dart';
import 'get_access_rule_filter.dart';
import 'get_access_rule_scope.dart';

/// Result data returned by getAccessRule.
class const GetAccessRuleResult({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final String? accountId,

  /// The available actions that a rule can apply to a matched request.
  final List<String>? allowedModes,

  /// The rule configuration.
  final GetAccessRuleConfiguration? configuration,

  /// The timestamp of when the rule was created.
  final String? createdOn,
  final GetAccessRuleFilter? filter,

  /// Unique identifier for a rule.
  final String? id,

  /// The action to apply to a matched request.
  /// Available values: "block", "challenge", "whitelist", "js*challenge", "managed*challenge".
  final String? mode,

  /// The timestamp of when the rule was last modified.
  final String? modifiedOn,

  /// An informative summary of the rule, typically used as a reminder or explanation.
  final String? notes,

  /// Unique identifier for a rule.
  final String? ruleId,

  /// All zones owned by the user will have the rule applied.
  final GetAccessRuleScope? scope,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowedModes': ?allowedModes,
      'configuration': ?configuration?.toMap(),
      'createdOn': ?createdOn,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'mode': ?mode,
      'modifiedOn': ?modifiedOn,
      'notes': ?notes,
      'ruleId': ?ruleId,
      'scope': ?scope?.toMap(),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      allowedModes: pulumi.decodeOptional(
        map['allowedModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      configuration: pulumi.decodeNullableObject(
        map['configuration'],
        GetAccessRuleConfiguration.fromMap,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetAccessRuleFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      notes: pulumi.decodeOptional(map['notes'], pulumi.decodeString),
      ruleId: pulumi.decodeOptional(map['ruleId'], pulumi.decodeString),
      scope: pulumi.decodeNullableObject(
        map['scope'],
        GetAccessRuleScope.fromMap,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
