// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_token_validation_rules_filter.dart';
import 'get_token_validation_rules_selector.dart';

/// Result data returned by getTokenValidationRules.
class const GetTokenValidationRulesResult({
  /// Action to take on requests that match operations included in `selector` and fail `expression`.
  /// Available values: "log", "block".
  final String? action,
  final String? createdAt,

  /// A human-readable description that gives more details than `title`.
  final String? description,

  /// Toggle rule on or off.
  final bool? enabled,

  /// Rule expression. Requests that fail to match this expression will be subject to `action`.
  final String? expression,
  final GetTokenValidationRulesFilter? filter,
  final String? id,
  final String? lastUpdated,

  /// UUID.
  final String? ruleId,
  final GetTokenValidationRulesSelector? selector,
  final String? title,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'createdAt': ?createdAt,
      'description': ?description,
      'enabled': ?enabled,
      'expression': ?expression,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'lastUpdated': ?lastUpdated,
      'ruleId': ?ruleId,
      'selector': ?selector?.toMap(),
      'title': ?title,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptional(map['action'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      expression: pulumi.decodeOptional(map['expression'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetTokenValidationRulesFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdated: pulumi.decodeOptional(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      ruleId: pulumi.decodeOptional(map['ruleId'], pulumi.decodeString),
      selector: pulumi.decodeNullableObject(
        map['selector'],
        GetTokenValidationRulesSelector.fromMap,
      ),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
