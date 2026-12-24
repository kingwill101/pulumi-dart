// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_token_validation_rules_list_result.dart';

/// Result data returned by getTokenValidationRulesList.
class const GetTokenValidationRulesListInvokeResult({
  /// Action to take on requests that match operations included in `selector` and fail `expression`.
  /// Available values: "log", "block".
  final String? action,

  /// Toggle rule on or off.
  final bool? enabled,

  /// Select rules with this host in `include`.
  final String? host,

  /// Select rules with this host in `include`.
  final String? hostname,

  /// Select rules with these IDs.
  final String? id,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetTokenValidationRulesListResult>? results,

  /// Select rules with these IDs.
  final String? ruleId,

  /// Select rules using any of these token configurations.
  final List<String>? tokenConfigurations,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'enabled': ?enabled,
      'host': ?host,
      'hostname': ?hostname,
      'id': ?id,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTokenValidationRulesListResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ruleId': ?ruleId,
      'tokenConfigurations': ?tokenConfigurations,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptional(map['action'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTokenValidationRulesListResult.fromMap,
        ),
      ),
      ruleId: pulumi.decodeOptional(map['ruleId'], pulumi.decodeString),
      tokenConfigurations: pulumi.decodeOptional(
        map['tokenConfigurations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
