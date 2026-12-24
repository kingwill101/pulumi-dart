// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stage_spec_response.dart';

/// Workflow Version Properties
class const WorkflowVersionV2PropertiesResponse({
  /// Resolved configuration values
  required final pulumi.Input<String> configuration,

  /// Provisioning state of resource
  required final pulumi.Input<String> provisioningState,

  /// Review id of resolved config for this workflow version
  required final pulumi.Input<String> reviewId,

  /// Revision number of resolved config for this workflow version
  required final pulumi.Input<int> revision,

  /// Execution specification
  final pulumi.Input<dynamic>? specification,

  /// A list of stage specs
  required final pulumi.Input<List<StageSpecResponse>> stageSpec,

  /// State of workflow version
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration': configuration,
      'provisioningState': provisioningState,
      'reviewId': reviewId,
      'revision': revision,
      'specification': ?specification,
      'stageSpec':
          pulumi.Input.mapInputValue<
            List<StageSpecResponse>,
            List<Map<String, dynamic>>
          >(
            stageSpec,
            (value) =>
                pulumi.Input.encodeList<
                  StageSpecResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeInput(
        map['configuration'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reviewId: pulumi.decodeInput(map['reviewId'], pulumi.decodeString),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeInt),
      specification: pulumi.decodeOptionalInput(
        map['specification'],
        (value) => value,
      ),
      stageSpec: pulumi.decodeInput(
        map['stageSpec'],
        (value) => pulumi.decodeObjectList(value, StageSpecResponse.fromMap),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
