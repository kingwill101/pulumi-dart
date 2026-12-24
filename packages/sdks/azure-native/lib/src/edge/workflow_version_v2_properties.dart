// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stage_spec.dart';

/// Workflow Version Properties
class const WorkflowVersionV2Properties({
  /// Execution specification
  final pulumi.Input<dynamic>? specification,

  /// A list of stage specs
  required final pulumi.Input<List<StageSpec>> stageSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'specification': ?specification,
      'stageSpec':
          pulumi
              .Input.mapInputValue<List<StageSpec>, List<Map<String, dynamic>>>(
            stageSpec,
            (value) => pulumi.Input.encodeList<StageSpec, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      specification: pulumi.decodeOptionalInput(
        map['specification'],
        (value) => value,
      ),
      stageSpec: pulumi.decodeInput(
        map['stageSpec'],
        (value) => pulumi.decodeObjectList(value, StageSpec.fromMap),
      ),
    );
  }
}
