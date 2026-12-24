// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_graph_connection_schema_settings.dart';

/// DataflowGraph DataflowGraphNode Connection Input.
class const DataflowGraphConnectionInput({
  /// Name of the input node.
  required final pulumi.Input<String> name,

  /// Schema settings for the input node.
  final pulumi.Input<DataflowGraphConnectionSchemaSettings?>? schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowGraphConnectionSchemaSettings,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        DataflowGraphConnectionSchemaSettings.fromMap,
      ),
    );
  }
}
