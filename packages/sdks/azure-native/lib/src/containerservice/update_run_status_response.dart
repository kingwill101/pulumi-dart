// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_image_selection_status_response.dart';
import 'update_stage_status_response.dart';
import 'update_status_response.dart';

/// The status of a UpdateRun.
class const UpdateRunStatusResponse({
  /// The node image upgrade specs for the update run. It is only set in update run when `NodeImageSelection.type` is `Consistent`.
  required final pulumi.Input<NodeImageSelectionStatusResponse>
  nodeImageSelection,

  /// The stages composing an update run. Stages are run sequentially withing an UpdateRun.
  required final pulumi.Input<List<UpdateStageStatusResponse>> stages,

  /// The status of the UpdateRun.
  required final pulumi.Input<UpdateStatusResponse> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeImageSelection':
          pulumi.Input.mapInputValue<
            NodeImageSelectionStatusResponse,
            Map<String, dynamic>
          >(nodeImageSelection, (value) => value.toMap()),
      'stages':
          pulumi.Input.mapInputValue<
            List<UpdateStageStatusResponse>,
            List<Map<String, dynamic>>
          >(
            stages,
            (value) =>
                pulumi.Input.encodeList<
                  UpdateStageStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status':
          pulumi.Input.mapInputValue<
            UpdateStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeImageSelection: pulumi.decodeObjectInput(
        map['nodeImageSelection'],
        NodeImageSelectionStatusResponse.fromMap,
      ),
      stages: pulumi.decodeInput(
        map['stages'],
        (value) =>
            pulumi.decodeObjectList(value, UpdateStageStatusResponse.fromMap),
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        UpdateStatusResponse.fromMap,
      ),
    );
  }
}
