// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_agent_blocking_rules_result.dart';

/// Result data returned by getUserAgentBlockingRules.
class const GetUserAgentBlockingRulesInvokeResult({
  /// A string to search for in the description of existing rules.
  final String? description,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// When true, indicates that the rule is currently paused.
  final bool? paused,

  /// The items returned by the data source
  final List<GetUserAgentBlockingRulesResult>? results,

  /// A string to search for in the user agent values of existing rules.
  final String? userAgent,

  /// Defines an identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'maxItems': ?maxItems,
      'paused': ?paused,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserAgentBlockingRulesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'userAgent': ?userAgent,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      paused: pulumi.decodeOptional(map['paused'], pulumi.decodeBool),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserAgentBlockingRulesResult.fromMap,
        ),
      ),
      userAgent: pulumi.decodeOptional(map['userAgent'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
