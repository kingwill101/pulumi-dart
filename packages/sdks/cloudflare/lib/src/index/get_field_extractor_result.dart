// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_field_extractor_rule.dart';

/// Result data returned by getFieldExtractor.
class const GetFieldExtractorResult({
  /// Cloudflare account ID.
  final String? accountId,

  /// Extractor type.
  final String? extractor,
  final List<GetFieldExtractorRule>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'extractor': ?extractor,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFieldExtractorRule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      extractor: pulumi.decodeOptional(map['extractor'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, GetFieldExtractorRule.fromMap),
      ),
    );
  }
}
