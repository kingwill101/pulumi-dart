// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_rule_response.dart';

/// Broker AuthorizationConfig properties
class AuthorizationConfigResponse {
  /// Enable caching of the authorization rules.
  final pulumi.Input<String?>? cache;

  /// The authorization rules to follow. If no rule is set, but Authorization Resource is used that would mean DenyAll.
  final pulumi.Input<List<AuthorizationRuleResponse>?>? rules;

  /// Creates a new [AuthorizationConfigResponse].
  /// [cache] Enable caching of the authorization rules.
  /// [rules] The authorization rules to follow. If no rule is set, but Authorization Resource is used that would mean DenyAll.
  new({pulumi.Input<String?>? cache, this.rules})
    : cache = cache ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cache': ?cache,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthorizationRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  AuthorizationRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cache: pulumi.decodeOptionalInput(map['cache'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, AuthorizationRuleResponse.fromMap),
      ),
    );
  }
}
