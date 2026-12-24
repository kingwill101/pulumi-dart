// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'token_validation_rules_position.dart';
import 'token_validation_rules_selector.dart';

/// Input properties used for looking up and filtering TokenValidationRules resources.
class const TokenValidationRulesState({
  /// Action to take on requests that match operations included in `selector` and fail `expression`.
  /// Available values: "log", "block".
  final pulumi.Input<String?>? action,
  final pulumi.Input<String?>? createdAt,

  /// A human-readable description that gives more details than `title`.
  final pulumi.Input<String?>? description,

  /// Toggle rule on or off.
  final pulumi.Input<bool?>? enabled,

  /// Rule expression. Requests that fail to match this expression will be subject to `action`.
  final pulumi.Input<String?>? expression,
  final pulumi.Input<String?>? lastUpdated,

  /// Update rule order among zone rules.
  final pulumi.Input<TokenValidationRulesPosition?>? position,

  /// Select operations covered by this rule.
  ///
  /// For details on selectors, see the [Cloudflare Docs](https://developers.cloudflare.com/api-shield/security/jwt-validation/).
  final pulumi.Input<TokenValidationRulesSelector?>? selector,

  /// A human-readable name for the rule.
  final pulumi.Input<String?>? title,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'createdAt': ?createdAt,
      'description': ?description,
      'enabled': ?enabled,
      'expression': ?expression,
      'lastUpdated': ?lastUpdated,
      'position':
          ?pulumi.Input.mapOptionalInputValue<
            TokenValidationRulesPosition,
            Map<String, dynamic>
          >(position, (value) => value.toMap()),
      'selector':
          ?pulumi.Input.mapOptionalInputValue<
            TokenValidationRulesSelector,
            Map<String, dynamic>
          >(selector, (value) => value.toMap()),
      'title': ?title,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      lastUpdated: pulumi.decodeOptionalInput(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      position: pulumi.decodeOptionalObjectInput(
        map['position'],
        TokenValidationRulesPosition.fromMap,
      ),
      selector: pulumi.decodeOptionalObjectInput(
        map['selector'],
        TokenValidationRulesSelector.fromMap,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
