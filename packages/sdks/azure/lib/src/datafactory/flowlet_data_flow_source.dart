// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flowlet_data_flow_source_dataset.dart';
import 'flowlet_data_flow_source_flowlet.dart';
import 'flowlet_data_flow_source_linked_service.dart';
import 'flowlet_data_flow_source_rejected_linked_service.dart';
import 'flowlet_data_flow_source_schema_linked_service.dart';

class const FlowletDataFlowSource({
  /// A `dataset` block as defined below.
  final pulumi.Input<FlowletDataFlowSourceDataset?>? dataset,

  /// The description for the Data Flow Source.
  final pulumi.Input<String?>? description,

  /// A `flowlet` block as defined below.
  final pulumi.Input<FlowletDataFlowSourceFlowlet?>? flowlet,

  /// A `linkedService` block as defined below.
  final pulumi.Input<FlowletDataFlowSourceLinkedService?>? linkedService,

  /// The name for the Data Flow Source.
  required final pulumi.Input<String> name,

  /// A `rejectedLinkedService` block as defined below.
  final pulumi.Input<FlowletDataFlowSourceRejectedLinkedService?>?
  rejectedLinkedService,

  /// A `schemaLinkedService` block as defined below.
  final pulumi.Input<FlowletDataFlowSourceSchemaLinkedService?>?
  schemaLinkedService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          ?pulumi.Input.mapOptionalInputValue<
            FlowletDataFlowSourceDataset,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'description': ?description,
      'flowlet':
          ?pulumi.Input.mapOptionalInputValue<
            FlowletDataFlowSourceFlowlet,
            Map<String, dynamic>
          >(flowlet, (value) => value.toMap()),
      'linkedService':
          ?pulumi.Input.mapOptionalInputValue<
            FlowletDataFlowSourceLinkedService,
            Map<String, dynamic>
          >(linkedService, (value) => value.toMap()),
      'name': name,
      'rejectedLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            FlowletDataFlowSourceRejectedLinkedService,
            Map<String, dynamic>
          >(rejectedLinkedService, (value) => value.toMap()),
      'schemaLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            FlowletDataFlowSourceSchemaLinkedService,
            Map<String, dynamic>
          >(schemaLinkedService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeOptionalObjectInput(
        map['dataset'],
        FlowletDataFlowSourceDataset.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      flowlet: pulumi.decodeOptionalObjectInput(
        map['flowlet'],
        FlowletDataFlowSourceFlowlet.fromMap,
      ),
      linkedService: pulumi.decodeOptionalObjectInput(
        map['linkedService'],
        FlowletDataFlowSourceLinkedService.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rejectedLinkedService: pulumi.decodeOptionalObjectInput(
        map['rejectedLinkedService'],
        FlowletDataFlowSourceRejectedLinkedService.fromMap,
      ),
      schemaLinkedService: pulumi.decodeOptionalObjectInput(
        map['schemaLinkedService'],
        FlowletDataFlowSourceSchemaLinkedService.fromMap,
      ),
    );
  }
}
