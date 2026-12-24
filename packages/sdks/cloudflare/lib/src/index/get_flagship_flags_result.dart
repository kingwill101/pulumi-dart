// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_flagship_flags_result_rule.dart';

class const GetFlagshipFlagsResult({
  /// Variation served when no rule matches or the flag is disabled. Must be a key in `variations`.
  required final pulumi.Input<String> defaultVariation,

  /// Optional operator-facing description. It does not affect flag evaluation.
  required final pulumi.Input<String> description,

  /// When false, the flag bypasses all rules and always serves `defaultVariation`.
  required final pulumi.Input<bool> enabled,

  /// Unique identifier for the flag within an app. Used in all evaluation and SDK calls.
  required final pulumi.Input<String> id,

  /// Unique identifier for the flag within an app. Used in all evaluation and SDK calls.
  required final pulumi.Input<String> key,

  /// Key-value metadata associated with the flag. Returned only when the flag has metadata.
  required final pulumi.Input<dynamic> metadata,

  /// Targeting rules evaluated in ascending `priority`; the first matching rule wins. An empty array means the flag always serves `defaultVariation`.
  required final pulumi.Input<List<GetFlagshipFlagsResultRule>> rules,

  /// Server-inferred value type shared by all of the flag's variations.
  /// Available values: "boolean", "string", "number", "json".
  required final pulumi.Input<String> type,
  required final pulumi.Input<String> updatedAt,
  required final pulumi.Input<String> updatedBy,

  /// Map of variation name to value. All values share the same type (boolean, string, number, or JSON object/array), and each serialized value stays within 10KB.
  required final pulumi.Input<Map<String, String>> variations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultVariation': defaultVariation,
      'description': description,
      'enabled': enabled,
      'id': id,
      'key': key,
      'metadata': metadata,
      'rules':
          pulumi.Input.mapInputValue<
            List<GetFlagshipFlagsResultRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  GetFlagshipFlagsResultRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'updatedAt': updatedAt,
      'updatedBy': updatedBy,
      'variations': variations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultVariation: pulumi.decodeInput(
        map['defaultVariation'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      metadata: pulumi.decodeInput(map['metadata'], (value) => value),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, GetFlagshipFlagsResultRule.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      updatedBy: pulumi.decodeInput(map['updatedBy'], pulumi.decodeString),
      variations: pulumi.decodeInput(
        map['variations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
