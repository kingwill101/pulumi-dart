// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_flow_reference.dart';
import 'dataset_reference.dart';
import 'linked_service_reference.dart';

/// Power query sink.
class const PowerQuerySink({
  /// Dataset reference.
  final pulumi.Input<DatasetReference?>? dataset,

  /// Transformation description.
  final pulumi.Input<String?>? description,

  /// Flowlet Reference
  final pulumi.Input<DataFlowReference?>? flowlet,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReference?>? linkedService,

  /// Transformation name.
  required final pulumi.Input<String> name,

  /// Rejected data linked service reference.
  final pulumi.Input<LinkedServiceReference?>? rejectedDataLinkedService,

  /// Schema linked service reference.
  final pulumi.Input<LinkedServiceReference?>? schemaLinkedService,

  /// sink script.
  final pulumi.Input<String?>? script,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetReference,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'description': ?description,
      'flowlet':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowReference,
            Map<String, dynamic>
          >(flowlet, (value) => value.toMap()),
      'linkedService':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedService, (value) => value.toMap()),
      'name': name,
      'rejectedDataLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(rejectedDataLinkedService, (value) => value.toMap()),
      'schemaLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(schemaLinkedService, (value) => value.toMap()),
      'script': ?script,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeOptionalObjectInput(
        map['dataset'],
        DatasetReference.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      flowlet: pulumi.decodeOptionalObjectInput(
        map['flowlet'],
        DataFlowReference.fromMap,
      ),
      linkedService: pulumi.decodeOptionalObjectInput(
        map['linkedService'],
        LinkedServiceReference.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rejectedDataLinkedService: pulumi.decodeOptionalObjectInput(
        map['rejectedDataLinkedService'],
        LinkedServiceReference.fromMap,
      ),
      schemaLinkedService: pulumi.decodeOptionalObjectInput(
        map['schemaLinkedService'],
        LinkedServiceReference.fromMap,
      ),
      script: pulumi.decodeOptionalInput(map['script'], pulumi.decodeString),
    );
  }
}
