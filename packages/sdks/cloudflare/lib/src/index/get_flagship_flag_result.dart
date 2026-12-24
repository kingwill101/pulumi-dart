// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_flagship_flag_filter.dart';
import 'get_flagship_flag_rule.dart';

/// Result data returned by getFlagshipFlag.
class const GetFlagshipFlagResult({
  /// Cloudflare account ID that owns the Flagship app.
  final String? accountId,

  /// Flagship app ID returned when the app was created.
  final String? appId,

  /// Variation served when no rule matches or the flag is disabled. Must be a key in `variations`.
  final String? defaultVariation,

  /// Optional operator-facing description. It does not affect flag evaluation.
  final String? description,

  /// When false, the flag bypasses all rules and always serves `defaultVariation`.
  final bool? enabled,
  final GetFlagshipFlagFilter? filter,

  /// Case-sensitive key identifying the flag within the app.
  final String? flagKey,

  /// Case-sensitive key identifying the flag within the app.
  final String? id,

  /// Unique identifier for the flag within an app. Used in all evaluation and SDK calls.
  final String? key,

  /// Key-value metadata associated with the flag. Returned only when the flag has metadata.
  final dynamic metadata,

  /// Targeting rules evaluated in ascending `priority`; the first matching rule wins. An empty array means the flag always serves `defaultVariation`.
  final List<GetFlagshipFlagRule>? rules,

  /// Value type of the flag's variations. Inferred from the variation values on write, so it may be omitted in requests.
  /// Available values: "boolean", "string", "number", "json".
  final String? type,
  final String? updatedAt,
  final String? updatedBy,

  /// Map of variation name to value. All values must be the same type (boolean, string, number, or JSON object/array). Each serialized value must be 10KB or smaller.
  final Map<String, String>? variations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'appId': ?appId,
      'defaultVariation': ?defaultVariation,
      'description': ?description,
      'enabled': ?enabled,
      'filter': ?filter?.toMap(),
      'flagKey': ?flagKey,
      'id': ?id,
      'key': ?key,
      'metadata': ?metadata,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFlagshipFlagRule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
      'updatedAt': ?updatedAt,
      'updatedBy': ?updatedBy,
      'variations': ?variations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      appId: pulumi.decodeOptional(map['appId'], pulumi.decodeString),
      defaultVariation: pulumi.decodeOptional(
        map['defaultVariation'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetFlagshipFlagFilter.fromMap,
      ),
      flagKey: pulumi.decodeOptional(map['flagKey'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      key: pulumi.decodeOptional(map['key'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(map['metadata'], (value) => value),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, GetFlagshipFlagRule.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      updatedBy: pulumi.decodeOptional(map['updatedBy'], pulumi.decodeString),
      variations: pulumi.decodeOptional(
        map['variations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
