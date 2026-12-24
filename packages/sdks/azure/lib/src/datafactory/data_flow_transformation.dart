// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_flow_transformation_dataset.dart';
import 'data_flow_transformation_flowlet.dart';
import 'data_flow_transformation_linked_service.dart';

class const DataFlowTransformation({
  /// A `dataset` block as defined below.
  final pulumi.Input<DataFlowTransformationDataset?>? dataset,

  /// The description for the Data Flow transformation.
  final pulumi.Input<String?>? description,

  /// A `flowlet` block as defined below.
  final pulumi.Input<DataFlowTransformationFlowlet?>? flowlet,

  /// A `linkedService` block as defined below.
  final pulumi.Input<DataFlowTransformationLinkedService?>? linkedService,

  /// The name for the Data Flow transformation.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowTransformationDataset,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'description': ?description,
      'flowlet':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowTransformationFlowlet,
            Map<String, dynamic>
          >(flowlet, (value) => value.toMap()),
      'linkedService':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowTransformationLinkedService,
            Map<String, dynamic>
          >(linkedService, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeOptionalObjectInput(
        map['dataset'],
        DataFlowTransformationDataset.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      flowlet: pulumi.decodeOptionalObjectInput(
        map['flowlet'],
        DataFlowTransformationFlowlet.fromMap,
      ),
      linkedService: pulumi.decodeOptionalObjectInput(
        map['linkedService'],
        DataFlowTransformationLinkedService.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
