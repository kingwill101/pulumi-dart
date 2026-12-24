// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_extractor_rule.dart';

/// {@template pulumi_index_field_extractor_field_extractor_args_doc}
/// The set of arguments for FieldExtractor.
/// {@endtemplate}
/// {@macro pulumi_index_field_extractor_field_extractor_args_doc}
class const FieldExtractorArgs({
  /// Cloudflare account ID.
  required final pulumi.Input<String> accountId,

  /// Extractor type.
  required final pulumi.Input<String> extractor,
  required final pulumi.Input<List<FieldExtractorRule>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'extractor': extractor,
      'rules':
          pulumi.Input.mapInputValue<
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
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      extractor: pulumi.decodeInput(map['extractor'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, FieldExtractorRule.fromMap),
      ),
    );
  }
}
