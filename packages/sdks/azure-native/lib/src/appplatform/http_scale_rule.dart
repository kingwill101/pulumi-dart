// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_rule_auth.dart';

/// Azure Spring Apps App Instance Http scaling rule.
class const HttpScaleRule({
  /// Authentication secrets for the custom scale rule.
  final pulumi.Input<List<ScaleRuleAuth>?>? auth,

  /// Metadata properties to describe http scale rule.
  final pulumi.Input<Map<String, String>?>? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auth':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScaleRuleAuth>,
            List<Map<String, dynamic>>
          >(
            auth,
            (value) =>
                pulumi.Input.encodeList<ScaleRuleAuth, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'metadata': ?metadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auth: pulumi.decodeOptionalInput(
        map['auth'],
        (value) => pulumi.decodeObjectList(value, ScaleRuleAuth.fromMap),
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
