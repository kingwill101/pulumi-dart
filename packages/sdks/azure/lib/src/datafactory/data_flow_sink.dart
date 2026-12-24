// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_flow_sink_dataset.dart';
import 'data_flow_sink_flowlet.dart';
import 'data_flow_sink_linked_service.dart';
import 'data_flow_sink_rejected_linked_service.dart';
import 'data_flow_sink_schema_linked_service.dart';

class const DataFlowSink({
  /// A `dataset` block as defined below.
  final pulumi.Input<DataFlowSinkDataset?>? dataset,

  /// The description for the Data Flow Source.
  final pulumi.Input<String?>? description,

  /// A `flowlet` block as defined below.
  final pulumi.Input<DataFlowSinkFlowlet?>? flowlet,

  /// A `linkedService` block as defined below.
  final pulumi.Input<DataFlowSinkLinkedService?>? linkedService,

  /// The name for the Data Flow Source.
  required final pulumi.Input<String> name,

  /// A `rejectedLinkedService` block as defined below.
  final pulumi.Input<DataFlowSinkRejectedLinkedService?>? rejectedLinkedService,

  /// A `schemaLinkedService` block as defined below.
  final pulumi.Input<DataFlowSinkSchemaLinkedService?>? schemaLinkedService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowSinkDataset,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'description': ?description,
      'flowlet':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowSinkFlowlet,
            Map<String, dynamic>
          >(flowlet, (value) => value.toMap()),
      'linkedService':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowSinkLinkedService,
            Map<String, dynamic>
          >(linkedService, (value) => value.toMap()),
      'name': name,
      'rejectedLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowSinkRejectedLinkedService,
            Map<String, dynamic>
          >(rejectedLinkedService, (value) => value.toMap()),
      'schemaLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowSinkSchemaLinkedService,
            Map<String, dynamic>
          >(schemaLinkedService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeOptionalObjectInput(
        map['dataset'],
        DataFlowSinkDataset.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      flowlet: pulumi.decodeOptionalObjectInput(
        map['flowlet'],
        DataFlowSinkFlowlet.fromMap,
      ),
      linkedService: pulumi.decodeOptionalObjectInput(
        map['linkedService'],
        DataFlowSinkLinkedService.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rejectedLinkedService: pulumi.decodeOptionalObjectInput(
        map['rejectedLinkedService'],
        DataFlowSinkRejectedLinkedService.fromMap,
      ),
      schemaLinkedService: pulumi.decodeOptionalObjectInput(
        map['schemaLinkedService'],
        DataFlowSinkSchemaLinkedService.fromMap,
      ),
    );
  }
}
