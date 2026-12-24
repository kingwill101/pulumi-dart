// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_flow_source_dataset.dart';
import 'data_flow_source_flowlet.dart';
import 'data_flow_source_linked_service.dart';
import 'data_flow_source_rejected_linked_service.dart';
import 'data_flow_source_schema_linked_service.dart';

class const DataFlowSource({
  /// A `dataset` block as defined below.
  final pulumi.Input<DataFlowSourceDataset?>? dataset,

  /// The description for the Data Flow Source.
  final pulumi.Input<String?>? description,

  /// A `flowlet` block as defined below.
  final pulumi.Input<DataFlowSourceFlowlet?>? flowlet,

  /// A `linkedService` block as defined below.
  final pulumi.Input<DataFlowSourceLinkedService?>? linkedService,

  /// The name for the Data Flow Source.
  required final pulumi.Input<String> name,

  /// A `rejectedLinkedService` block as defined below.
  final pulumi.Input<DataFlowSourceRejectedLinkedService?>?
  rejectedLinkedService,

  /// A `schemaLinkedService` block as defined below.
  final pulumi.Input<DataFlowSourceSchemaLinkedService?>? schemaLinkedService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowSourceDataset,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'description': ?description,
      'flowlet':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowSourceFlowlet,
            Map<String, dynamic>
          >(flowlet, (value) => value.toMap()),
      'linkedService':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowSourceLinkedService,
            Map<String, dynamic>
          >(linkedService, (value) => value.toMap()),
      'name': name,
      'rejectedLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowSourceRejectedLinkedService,
            Map<String, dynamic>
          >(rejectedLinkedService, (value) => value.toMap()),
      'schemaLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowSourceSchemaLinkedService,
            Map<String, dynamic>
          >(schemaLinkedService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeOptionalObjectInput(
        map['dataset'],
        DataFlowSourceDataset.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      flowlet: pulumi.decodeOptionalObjectInput(
        map['flowlet'],
        DataFlowSourceFlowlet.fromMap,
      ),
      linkedService: pulumi.decodeOptionalObjectInput(
        map['linkedService'],
        DataFlowSourceLinkedService.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rejectedLinkedService: pulumi.decodeOptionalObjectInput(
        map['rejectedLinkedService'],
        DataFlowSourceRejectedLinkedService.fromMap,
      ),
      schemaLinkedService: pulumi.decodeOptionalObjectInput(
        map['schemaLinkedService'],
        DataFlowSourceSchemaLinkedService.fromMap,
      ),
    );
  }
}
