// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_graph_destination_schema_settings.dart';

/// DataflowGraph destination node settings.
class const DataflowGraphDestinationNodeSettings({
  /// Data destination at the endpoint.
  required final pulumi.Input<String> dataDestination,

  /// The name of the DataflowEndpoint resource .
  required final pulumi.Input<String> endpointRef,

  /// Output schema settings.
  final pulumi.Input<DataflowGraphDestinationSchemaSettings?>?
  outputSchemaSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDestination': dataDestination,
      'endpointRef': endpointRef,
      'outputSchemaSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowGraphDestinationSchemaSettings,
            Map<String, dynamic>
          >(outputSchemaSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDestination: pulumi.decodeInput(
        map['dataDestination'],
        pulumi.decodeString,
      ),
      endpointRef: pulumi.decodeInput(map['endpointRef'], pulumi.decodeString),
      outputSchemaSettings: pulumi.decodeOptionalObjectInput(
        map['outputSchemaSettings'],
        DataflowGraphDestinationSchemaSettings.fromMap,
      ),
    );
  }
}
