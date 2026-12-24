// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_reference.dart';

/// Pipeline that needs to be triggered with the given parameters.
class const TriggerPipelineReference({
  /// Pipeline parameters.
  final pulumi.Input<dynamic>? parameters,

  /// Pipeline reference.
  final pulumi.Input<PipelineReference?>? pipelineReference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters': ?parameters,
      'pipelineReference':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineReference,
            Map<String, dynamic>
          >(pipelineReference, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => value,
      ),
      pipelineReference: pulumi.decodeOptionalObjectInput(
        map['pipelineReference'],
        PipelineReference.fromMap,
      ),
    );
  }
}
