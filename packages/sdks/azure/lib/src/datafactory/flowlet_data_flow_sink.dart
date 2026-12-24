// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flowlet_data_flow_sink_dataset.dart';
import 'flowlet_data_flow_sink_flowlet.dart';
import 'flowlet_data_flow_sink_linked_service.dart';
import 'flowlet_data_flow_sink_rejected_linked_service.dart';
import 'flowlet_data_flow_sink_schema_linked_service.dart';

class const FlowletDataFlowSink({
  /// A `dataset` block as defined below.
  final pulumi.Input<FlowletDataFlowSinkDataset?>? dataset,

  /// The description for the Data Flow Source.
  final pulumi.Input<String?>? description,

  /// A `flowlet` block as defined below.
  final pulumi.Input<FlowletDataFlowSinkFlowlet?>? flowlet,

  /// A `linkedService` block as defined below.
  final pulumi.Input<FlowletDataFlowSinkLinkedService?>? linkedService,

  /// The name for the Data Flow Source.
  required final pulumi.Input<String> name,

  /// A `rejectedLinkedService` block as defined below.
  final pulumi.Input<FlowletDataFlowSinkRejectedLinkedService?>?
  rejectedLinkedService,

  /// A `schemaLinkedService` block as defined below.
  final pulumi.Input<FlowletDataFlowSinkSchemaLinkedService?>?
  schemaLinkedService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          ?pulumi.Input.mapOptionalInputValue<
            FlowletDataFlowSinkDataset,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'description': ?description,
      'flowlet':
          ?pulumi.Input.mapOptionalInputValue<
            FlowletDataFlowSinkFlowlet,
            Map<String, dynamic>
          >(flowlet, (value) => value.toMap()),
      'linkedService':
          ?pulumi.Input.mapOptionalInputValue<
            FlowletDataFlowSinkLinkedService,
            Map<String, dynamic>
          >(linkedService, (value) => value.toMap()),
      'name': name,
      'rejectedLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            FlowletDataFlowSinkRejectedLinkedService,
            Map<String, dynamic>
          >(rejectedLinkedService, (value) => value.toMap()),
      'schemaLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            FlowletDataFlowSinkSchemaLinkedService,
            Map<String, dynamic>
          >(schemaLinkedService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeOptionalObjectInput(
        map['dataset'],
        FlowletDataFlowSinkDataset.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      flowlet: pulumi.decodeOptionalObjectInput(
        map['flowlet'],
        FlowletDataFlowSinkFlowlet.fromMap,
      ),
      linkedService: pulumi.decodeOptionalObjectInput(
        map['linkedService'],
        FlowletDataFlowSinkLinkedService.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rejectedLinkedService: pulumi.decodeOptionalObjectInput(
        map['rejectedLinkedService'],
        FlowletDataFlowSinkRejectedLinkedService.fromMap,
      ),
      schemaLinkedService: pulumi.decodeOptionalObjectInput(
        map['schemaLinkedService'],
        FlowletDataFlowSinkSchemaLinkedService.fromMap,
      ),
    );
  }
}
