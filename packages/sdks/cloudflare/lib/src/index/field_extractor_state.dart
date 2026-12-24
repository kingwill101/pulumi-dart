// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_extractor_rule.dart';

/// Input properties used for looking up and filtering FieldExtractor resources.
class const FieldExtractorState({
  /// Cloudflare account ID.
  final pulumi.Input<String?>? accountId,

  /// Extractor type.
  final pulumi.Input<String?>? extractor,
  final pulumi.Input<List<FieldExtractorRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'extractor': ?extractor,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<FieldExtractorRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  FieldExtractorRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      extractor: pulumi.decodeOptionalInput(
        map['extractor'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, FieldExtractorRule.fromMap),
      ),
    );
  }
}
