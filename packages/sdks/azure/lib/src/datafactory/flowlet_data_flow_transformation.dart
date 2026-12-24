// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flowlet_data_flow_transformation_dataset.dart';
import 'flowlet_data_flow_transformation_flowlet.dart';
import 'flowlet_data_flow_transformation_linked_service.dart';

class const FlowletDataFlowTransformation({
  /// A `dataset` block as defined below.
  final pulumi.Input<FlowletDataFlowTransformationDataset?>? dataset,

  /// The description for the Data Flow transformation.
  final pulumi.Input<String?>? description,

  /// A `flowlet` block as defined below.
  final pulumi.Input<FlowletDataFlowTransformationFlowlet?>? flowlet,

  /// A `linkedService` block as defined below.
  final pulumi.Input<FlowletDataFlowTransformationLinkedService?>?
  linkedService,

  /// The name for the Data Flow transformation.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          ?pulumi.Input.mapOptionalInputValue<
            FlowletDataFlowTransformationDataset,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'description': ?description,
      'flowlet':
          ?pulumi.Input.mapOptionalInputValue<
            FlowletDataFlowTransformationFlowlet,
            Map<String, dynamic>
          >(flowlet, (value) => value.toMap()),
      'linkedService':
          ?pulumi.Input.mapOptionalInputValue<
            FlowletDataFlowTransformationLinkedService,
            Map<String, dynamic>
          >(linkedService, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeOptionalObjectInput(
        map['dataset'],
        FlowletDataFlowTransformationDataset.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      flowlet: pulumi.decodeOptionalObjectInput(
        map['flowlet'],
        FlowletDataFlowTransformationFlowlet.fromMap,
      ),
      linkedService: pulumi.decodeOptionalObjectInput(
        map['linkedService'],
        FlowletDataFlowTransformationLinkedService.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
