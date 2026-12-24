// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_token_validation_rules_list_result_selector.dart';

class const GetTokenValidationRulesListResult({
  /// Action to take on requests that match operations included in `selector` and fail `expression`.
  /// Available values: "log", "block".
  required final pulumi.Input<String> action,
  required final pulumi.Input<String> createdAt,

  /// A human-readable description that gives more details than `title`.
  required final pulumi.Input<String> description,

  /// Toggle rule on or off.
  required final pulumi.Input<bool> enabled,

  /// Rule expression. Requests that fail to match this expression will be subject to `action`.
  required final pulumi.Input<String> expression,

  /// Select rules with these IDs.
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> lastUpdated,

  /// Select operations covered by this rule.
  ///
  /// For details on selectors, see the [Cloudflare Docs](https://developers.cloudflare.com/api-shield/security/jwt-validation/).
  required final pulumi.Input<GetTokenValidationRulesListResultSelector>
  selector,

  /// A human-readable name for the rule.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'createdAt': createdAt,
      'description': description,
      'enabled': enabled,
      'expression': expression,
      'id': id,
      'lastUpdated': lastUpdated,
      'selector':
          pulumi.Input.mapInputValue<
            GetTokenValidationRulesListResultSelector,
            Map<String, dynamic>
          >(selector, (value) => value.toMap()),
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastUpdated: pulumi.decodeInput(map['lastUpdated'], pulumi.decodeString),
      selector: pulumi.decodeObjectInput(
        map['selector'],
        GetTokenValidationRulesListResultSelector.fromMap,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
