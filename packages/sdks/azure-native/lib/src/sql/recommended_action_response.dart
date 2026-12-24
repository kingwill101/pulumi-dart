// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recommended_action_error_info_response.dart';
import 'recommended_action_impact_record_response.dart';
import 'recommended_action_implementation_info_response.dart';
import 'recommended_action_metric_info_response.dart';
import 'recommended_action_state_info_response.dart';

/// Database, Server or Elastic Pool Recommended Action.
class const RecommendedActionResponse({
  /// Gets additional details specific to this recommended action.
  required final pulumi.Input<Map<String, String>> details,

  /// Gets the error details if and why this recommended action is put to error state.
  required final pulumi.Input<RecommendedActionErrorInfoResponse> errorDetails,

  /// Gets the estimated impact info for this recommended action e.g., Estimated CPU gain, Estimated Disk Space change
  required final pulumi.Input<List<RecommendedActionImpactRecordResponse>>
  estimatedImpact,

  /// Gets the time taken for applying this recommended action on user resource. e.g., time taken for index creation
  required final pulumi.Input<String> executeActionDuration,

  /// Gets if approval for applying this recommended action was given by user/system.
  required final pulumi.Input<String> executeActionInitiatedBy,

  /// Gets the time when this recommended action was approved for execution.
  required final pulumi.Input<String> executeActionInitiatedTime,

  /// Gets the time when system started applying this recommended action on the user resource. e.g., index creation start time
  required final pulumi.Input<String> executeActionStartTime,

  /// Resource ID.
  required final pulumi.Input<String> id,

  /// Gets the implementation details of this recommended action for user to apply it manually.
  required final pulumi.Input<RecommendedActionImplementationInfoResponse>
  implementationDetails,

  /// Gets if this recommended action was suggested some time ago but user chose to ignore this and system added a new recommended action again.
  required final pulumi.Input<bool> isArchivedAction,

  /// Gets if this recommended action is actionable by user
  required final pulumi.Input<bool> isExecutableAction,

  /// Gets if changes applied by this recommended action can be reverted by user
  required final pulumi.Input<bool> isRevertableAction,

  /// Resource kind.
  required final pulumi.Input<String> kind,

  /// Gets time when this recommended action was last refreshed.
  required final pulumi.Input<String> lastRefresh,

  /// Gets the linked objects, if any.
  required final pulumi.Input<List<String>> linkedObjects,

  /// Resource location.
  required final pulumi.Input<String> location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// Gets the observed/actual impact info for this recommended action e.g., Actual CPU gain, Actual Disk Space change
  required final pulumi.Input<List<RecommendedActionImpactRecordResponse>>
  observedImpact,

  /// Gets the reason for recommending this action. e.g., DuplicateIndex
  required final pulumi.Input<String> recommendationReason,

  /// Gets the time taken for reverting changes of this recommended action on user resource. e.g., time taken for dropping the created index.
  required final pulumi.Input<String> revertActionDuration,

  /// Gets if approval for reverting this recommended action was given by user/system.
  required final pulumi.Input<String> revertActionInitiatedBy,

  /// Gets the time when this recommended action was approved for revert.
  required final pulumi.Input<String> revertActionInitiatedTime,

  /// Gets the time when system started reverting changes of this recommended action on user resource. e.g., time when index drop is executed.
  required final pulumi.Input<String> revertActionStartTime,

  /// Gets the impact of this recommended action. Possible values are 1 - Low impact, 2 - Medium Impact and 3 - High Impact
  required final pulumi.Input<int> score,

  /// Gets the info of the current state the recommended action is in.
  required final pulumi.Input<RecommendedActionStateInfoResponse> state,

  /// Gets the time series info of metrics for this recommended action e.g., CPU consumption time series
  required final pulumi.Input<List<RecommendedActionMetricInfoResponse>>
  timeSeries,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// Gets the time since when this recommended action is valid.
  required final pulumi.Input<String> validSince,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': details,
      'errorDetails':
          pulumi.Input.mapInputValue<
            RecommendedActionErrorInfoResponse,
            Map<String, dynamic>
          >(errorDetails, (value) => value.toMap()),
      'estimatedImpact':
          pulumi.Input.mapInputValue<
            List<RecommendedActionImpactRecordResponse>,
            List<Map<String, dynamic>>
          >(
            estimatedImpact,
            (value) =>
                pulumi.Input.encodeList<
                  RecommendedActionImpactRecordResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'executeActionDuration': executeActionDuration,
      'executeActionInitiatedBy': executeActionInitiatedBy,
      'executeActionInitiatedTime': executeActionInitiatedTime,
      'executeActionStartTime': executeActionStartTime,
      'id': id,
      'implementationDetails':
          pulumi.Input.mapInputValue<
            RecommendedActionImplementationInfoResponse,
            Map<String, dynamic>
          >(implementationDetails, (value) => value.toMap()),
      'isArchivedAction': isArchivedAction,
      'isExecutableAction': isExecutableAction,
      'isRevertableAction': isRevertableAction,
      'kind': kind,
      'lastRefresh': lastRefresh,
      'linkedObjects': linkedObjects,
      'location': location,
      'name': name,
      'observedImpact':
          pulumi.Input.mapInputValue<
            List<RecommendedActionImpactRecordResponse>,
            List<Map<String, dynamic>>
          >(
            observedImpact,
            (value) =>
                pulumi.Input.encodeList<
                  RecommendedActionImpactRecordResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recommendationReason': recommendationReason,
      'revertActionDuration': revertActionDuration,
      'revertActionInitiatedBy': revertActionInitiatedBy,
      'revertActionInitiatedTime': revertActionInitiatedTime,
      'revertActionStartTime': revertActionStartTime,
      'score': score,
      'state':
          pulumi.Input.mapInputValue<
            RecommendedActionStateInfoResponse,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
      'timeSeries':
          pulumi.Input.mapInputValue<
            List<RecommendedActionMetricInfoResponse>,
            List<Map<String, dynamic>>
          >(
            timeSeries,
            (value) =>
                pulumi.Input.encodeList<
                  RecommendedActionMetricInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'validSince': validSince,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeInput(
        map['details'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      errorDetails: pulumi.decodeObjectInput(
        map['errorDetails'],
        RecommendedActionErrorInfoResponse.fromMap,
      ),
      estimatedImpact: pulumi.decodeInput(
        map['estimatedImpact'],
        (value) => pulumi.decodeObjectList(
          value,
          RecommendedActionImpactRecordResponse.fromMap,
        ),
      ),
      executeActionDuration: pulumi.decodeInput(
        map['executeActionDuration'],
        pulumi.decodeString,
      ),
      executeActionInitiatedBy: pulumi.decodeInput(
        map['executeActionInitiatedBy'],
        pulumi.decodeString,
      ),
      executeActionInitiatedTime: pulumi.decodeInput(
        map['executeActionInitiatedTime'],
        pulumi.decodeString,
      ),
      executeActionStartTime: pulumi.decodeInput(
        map['executeActionStartTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      implementationDetails: pulumi.decodeObjectInput(
        map['implementationDetails'],
        RecommendedActionImplementationInfoResponse.fromMap,
      ),
      isArchivedAction: pulumi.decodeInput(
        map['isArchivedAction'],
        pulumi.decodeBool,
      ),
      isExecutableAction: pulumi.decodeInput(
        map['isExecutableAction'],
        pulumi.decodeBool,
      ),
      isRevertableAction: pulumi.decodeInput(
        map['isRevertableAction'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      lastRefresh: pulumi.decodeInput(map['lastRefresh'], pulumi.decodeString),
      linkedObjects: pulumi.decodeInput(
        map['linkedObjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      observedImpact: pulumi.decodeInput(
        map['observedImpact'],
        (value) => pulumi.decodeObjectList(
          value,
          RecommendedActionImpactRecordResponse.fromMap,
        ),
      ),
      recommendationReason: pulumi.decodeInput(
        map['recommendationReason'],
        pulumi.decodeString,
      ),
      revertActionDuration: pulumi.decodeInput(
        map['revertActionDuration'],
        pulumi.decodeString,
      ),
      revertActionInitiatedBy: pulumi.decodeInput(
        map['revertActionInitiatedBy'],
        pulumi.decodeString,
      ),
      revertActionInitiatedTime: pulumi.decodeInput(
        map['revertActionInitiatedTime'],
        pulumi.decodeString,
      ),
      revertActionStartTime: pulumi.decodeInput(
        map['revertActionStartTime'],
        pulumi.decodeString,
      ),
      score: pulumi.decodeInput(map['score'], pulumi.decodeInt),
      state: pulumi.decodeObjectInput(
        map['state'],
        RecommendedActionStateInfoResponse.fromMap,
      ),
      timeSeries: pulumi.decodeInput(
        map['timeSeries'],
        (value) => pulumi.decodeObjectList(
          value,
          RecommendedActionMetricInfoResponse.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      validSince: pulumi.decodeInput(map['validSince'], pulumi.decodeString),
    );
  }
}
