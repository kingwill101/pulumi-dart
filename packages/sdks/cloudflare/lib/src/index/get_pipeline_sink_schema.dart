// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_sink_schema_field.dart';

class const GetPipelineSinkSchema({
  required final pulumi.Input<List<GetPipelineSinkSchemaField>> fields,
  required final pulumi.Input<bool> inferred,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          pulumi.Input.mapInputValue<
            List<GetPipelineSinkSchemaField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  GetPipelineSinkSchemaField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inferred': inferred,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeInput(
        map['fields'],
        (value) =>
            pulumi.decodeObjectList(value, GetPipelineSinkSchemaField.fromMap),
      ),
      inferred: pulumi.decodeInput(map['inferred'], pulumi.decodeBool),
    );
  }
}
