// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flagship_flag_rule.dart';

/// {@template pulumi_index_flagship_flag_flagship_flag_args_doc}
/// The set of arguments for FlagshipFlag.
/// {@endtemplate}
/// {@macro pulumi_index_flagship_flag_flagship_flag_args_doc}
class const FlagshipFlagArgs({
  /// Cloudflare account ID that owns the Flagship app.
  required final pulumi.Input<String> accountId,

  /// Flagship app ID returned when the app was created.
  required final pulumi.Input<String> appId,

  /// Variation served when no rule matches or the flag is disabled. Must be a key in `variations`.
  required final pulumi.Input<String> defaultVariation,

  /// Optional operator-facing description. It does not affect flag evaluation.
  final pulumi.Input<String?>? description,

  /// When false, the flag bypasses all rules and always serves `defaultVariation`.
  required final pulumi.Input<bool> enabled,

  /// Unique identifier for the flag within an app. Used in all evaluation and SDK calls.
  required final pulumi.Input<String> key,

  /// Key-value metadata associated with the flag. `null` or an empty object clears existing metadata; omission semantics depend on the endpoint (PUT clears it, PATCH preserves it).
  final pulumi.Input<dynamic>? metadata,

  /// Targeting rules evaluated in ascending `priority`; the first matching rule wins. An empty array means the flag always serves `defaultVariation`.
  required final pulumi.Input<List<FlagshipFlagRule>> rules,

  /// Deprecated compatibility field. Omit it; the API ignores this value and infers the type from the flag's variations.
  /// Available values: "boolean", "string", "number", "json".
  final pulumi.Input<String?>? type,

  /// Map of variation name to value. All values share the same type (boolean, string, number, or JSON object/array), and each serialized value stays within 10KB.
  required final pulumi.Input<dynamic> variations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'appId': appId,
      'defaultVariation': defaultVariation,
      'description': ?description,
      'enabled': enabled,
      'key': key,
      'metadata': ?metadata,
      'rules':
          pulumi.Input.mapInputValue<
            List<FlagshipFlagRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<FlagshipFlagRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'type': ?type,
      'variations': variations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      defaultVariation: pulumi.decodeInput(
        map['defaultVariation'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, FlagshipFlagRule.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      variations: pulumi.decodeInput(map['variations'], (value) => value),
    );
  }
}
