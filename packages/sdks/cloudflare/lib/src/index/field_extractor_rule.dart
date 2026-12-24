// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_extractor_rule_field.dart';

class const FieldExtractorRule({
  final pulumi.Input<String?>? description,
  required final pulumi.Input<List<FieldExtractorRuleField>> fields,
  required final pulumi.Input<String> ref,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'fields':
          pulumi.Input.mapInputValue<
            List<FieldExtractorRuleField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  FieldExtractorRuleField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ref': ref,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fields: pulumi.decodeInput(
        map['fields'],
        (value) =>
            pulumi.decodeObjectList(value, FieldExtractorRuleField.fromMap),
      ),
      ref: pulumi.decodeInput(map['ref'], pulumi.decodeString),
    );
  }
}
