// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_sink_schema_field.dart';

class const PipelineSinkSchema({
  final pulumi.Input<List<PipelineSinkSchemaField>?>? fields,
  final pulumi.Input<bool?>? inferred,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineSinkSchemaField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineSinkSchemaField,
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
            pulumi.decodeObjectList(value, PipelineSinkSchemaField.fromMap),
      ),
      inferred: pulumi.decodeOptionalInput(map['inferred'], pulumi.decodeBool),
    );
  }
}
