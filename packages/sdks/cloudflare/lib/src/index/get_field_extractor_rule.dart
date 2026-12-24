// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_field_extractor_rule_field.dart';

class const GetFieldExtractorRule({
  /// Human-readable rule description.
  required final pulumi.Input<String> description,
  required final pulumi.Input<List<GetFieldExtractorRuleField>> fields,

  /// Stable rule identifier.
  required final pulumi.Input<String> ref,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'fields':
          pulumi.Input.mapInputValue<
            List<GetFieldExtractorRuleField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  GetFieldExtractorRuleField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ref': ref,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      fields: pulumi.decodeInput(
        map['fields'],
        (value) =>
            pulumi.decodeObjectList(value, GetFieldExtractorRuleField.fromMap),
      ),
      ref: pulumi.decodeInput(map['ref'], pulumi.decodeString),
    );
  }
}
