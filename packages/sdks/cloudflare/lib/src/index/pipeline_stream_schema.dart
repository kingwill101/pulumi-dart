// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_stream_schema_field.dart';

class const PipelineStreamSchema({
  final pulumi.Input<List<PipelineStreamSchemaField>?>? fields,
  final pulumi.Input<bool?>? inferred,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineStreamSchemaField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineStreamSchemaField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inferred': ?inferred,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) =>
            pulumi.decodeObjectList(value, PipelineStreamSchemaField.fromMap),
      ),
      inferred: pulumi.decodeOptionalInput(map['inferred'], pulumi.decodeBool),
    );
  }
}
