// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_access_rules_configuration.dart';
import 'get_access_rules_result.dart';

/// Result data returned by getAccessRules.
class const GetAccessRulesInvokeResult({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final String? accountId,
  final GetAccessRulesConfiguration? configuration,

  /// Defines the direction used to sort returned rules.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Defines the search requirements. When set to `all`, all the search requirements must match. When set to `any`, only one of the search requirements has to match.
  /// Available values: "any", "all".
  final String? match,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The action to apply to a matched request.
  /// Available values: "block", "challenge", "whitelist", "js*challenge", "managed*challenge".
  final String? mode,

  /// Defines the string to search for in the notes of existing IP Access rules.
  /// Notes: For example, the string 'attack' would match IP Access rules with notes 'Attack 26/02' and 'Attack 27/02'. The search is case insensitive.
  final String? notes,

  /// Defines the field used to sort returned rules.
  /// Available values: "configuration.target", "configuration.value", "mode".
  final String? order,

  /// The items returned by the data source
  final List<GetAccessRulesResult>? results,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'configuration': ?configuration?.toMap(),
      'direction': ?direction,
      'match': ?match,
      'maxItems': ?maxItems,
      'mode': ?mode,
      'notes': ?notes,
      'order': ?order,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccessRulesResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      configuration: pulumi.decodeNullableObject(
        map['configuration'],
        GetAccessRulesConfiguration.fromMap,
      ),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      match: pulumi.decodeOptional(map['match'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      notes: pulumi.decodeOptional(map['notes'], pulumi.decodeString),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(value, GetAccessRulesResult.fromMap),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
