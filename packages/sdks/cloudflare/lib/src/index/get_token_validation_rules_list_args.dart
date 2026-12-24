// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_token_validation_rules_list_get_token_validation_rules_list_args_doc}
/// Arguments for getTokenValidationRulesList.
/// {@endtemplate}
/// {@macro pulumi_index_get_token_validation_rules_list_get_token_validation_rules_list_args_doc}
class const GetTokenValidationRulesListArgs({
  /// Action to take on requests that match operations included in `selector` and fail `expression`.
  /// Available values: "log", "block".
  final pulumi.Input<String?>? action,

  /// Toggle rule on or off.
  final pulumi.Input<bool?>? enabled,

  /// Select rules with this host in `include`.
  final pulumi.Input<String?>? host,

  /// Select rules with this host in `include`.
  final pulumi.Input<String?>? hostname,

  /// Select rules with these IDs.
  final pulumi.Input<String?>? id,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Select rules with these IDs.
  final pulumi.Input<String?>? ruleId,

  /// Select rules using any of these token configurations.
  final pulumi.Input<List<String>?>? tokenConfigurations,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'enabled': ?enabled,
      'host': ?host,
      'hostname': ?hostname,
      'id': ?id,
      'maxItems': ?maxItems,
      'ruleId': ?ruleId,
      'tokenConfigurations': ?tokenConfigurations,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeString),
      tokenConfigurations: pulumi.decodeOptionalInput(
        map['tokenConfigurations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
