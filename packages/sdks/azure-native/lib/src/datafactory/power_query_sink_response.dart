// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_flow_reference_response.dart';
import 'dataset_reference_response.dart';
import 'linked_service_reference_response.dart';

/// Power query sink.
class const PowerQuerySinkResponse({
  /// Dataset reference.
  final pulumi.Input<DatasetReferenceResponse?>? dataset,

  /// Transformation description.
  final pulumi.Input<String?>? description,

  /// Flowlet Reference
  final pulumi.Input<DataFlowReferenceResponse?>? flowlet,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? linkedService,

  /// Transformation name.
  required final pulumi.Input<String> name,

  /// Rejected data linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>?
  rejectedDataLinkedService,

  /// Schema linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? schemaLinkedService,

  /// sink script.
  final pulumi.Input<String?>? script,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetReferenceResponse,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'description': ?description,
      'flowlet':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowReferenceResponse,
            Map<String, dynamic>
          >(flowlet, (value) => value.toMap()),
      'linkedService':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedService, (value) => value.toMap()),
      'name': name,
      'rejectedDataLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(rejectedDataLinkedService, (value) => value.toMap()),
      'schemaLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(schemaLinkedService, (value) => value.toMap()),
      'script': ?script,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeOptionalObjectInput(
        map['dataset'],
        DatasetReferenceResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      flowlet: pulumi.decodeOptionalObjectInput(
        map['flowlet'],
        DataFlowReferenceResponse.fromMap,
      ),
      linkedService: pulumi.decodeOptionalObjectInput(
        map['linkedService'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rejectedDataLinkedService: pulumi.decodeOptionalObjectInput(
        map['rejectedDataLinkedService'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      schemaLinkedService: pulumi.decodeOptionalObjectInput(
        map['schemaLinkedService'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      script: pulumi.decodeOptionalInput(map['script'], pulumi.decodeString),
    );
  }
}
