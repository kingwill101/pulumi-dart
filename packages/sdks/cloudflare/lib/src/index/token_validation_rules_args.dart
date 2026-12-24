// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'token_validation_rules_position.dart';
import 'token_validation_rules_selector.dart';

/// {@template pulumi_index_token_validation_rules_token_validation_rules_args_doc}
/// The set of arguments for TokenValidationRules.
/// {@endtemplate}
/// {@macro pulumi_index_token_validation_rules_token_validation_rules_args_doc}
class const TokenValidationRulesArgs({
  /// Action to take on requests that match operations included in `selector` and fail `expression`.
  /// Available values: "log", "block".
  required final pulumi.Input<String> action,

  /// A human-readable description that gives more details than `title`.
  required final pulumi.Input<String> description,

  /// Toggle rule on or off.
  required final pulumi.Input<bool> enabled,

  /// Rule expression. Requests that fail to match this expression will be subject to `action`.
  required final pulumi.Input<String> expression,

  /// Update rule order among zone rules.
  final pulumi.Input<TokenValidationRulesPosition?>? position,

  /// Select operations covered by this rule.
  ///
  /// For details on selectors, see the [Cloudflare Docs](https://developers.cloudflare.com/api-shield/security/jwt-validation/).
  required final pulumi.Input<TokenValidationRulesSelector> selector,

  /// A human-readable name for the rule.
  required final pulumi.Input<String> title,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': description,
      'enabled': enabled,
      'expression': expression,
      'position':
          ?pulumi.Input.mapOptionalInputValue<
            TokenValidationRulesPosition,
            Map<String, dynamic>
          >(position, (value) => value.toMap()),
      'selector':
          pulumi.Input.mapInputValue<
            TokenValidationRulesSelector,
            Map<String, dynamic>
          >(selector, (value) => value.toMap()),
      'title': title,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      position: pulumi.decodeOptionalObjectInput(
        map['position'],
        TokenValidationRulesPosition.fromMap,
      ),
      selector: pulumi.decodeObjectInput(
        map['selector'],
        TokenValidationRulesSelector.fromMap,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
