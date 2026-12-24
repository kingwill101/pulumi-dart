// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';
import 'solution_dependency_response.dart';

/// Solution Version Properties
class const SolutionVersionPropertiesResponse({
  /// The type of the latest action performed on this solution version.
  required final pulumi.Input<String> actionType,

  /// Resolved configuration values
  required final pulumi.Input<String> configuration,

  /// Error Details if any failure is there
  required final pulumi.Input<ErrorDetailResponse> errorDetails,

  /// External validation id
  required final pulumi.Input<String> externalValidationId,

  /// The URI for tracking the latest action performed on this solution version.
  required final pulumi.Input<String> latestActionTrackingUri,

  /// Provisioning state of resource
  required final pulumi.Input<String> provisioningState,

  /// Review id of resolved config for this solution version
  required final pulumi.Input<String> reviewId,

  /// Revision number of resolved config for this solution version
  required final pulumi.Input<int> revision,

  /// Solution Dependency Context
  required final pulumi.Input<List<SolutionDependencyResponse>>
  solutionDependencies,

  /// Solution instance name
  required final pulumi.Input<String> solutionInstanceName,

  /// Solution Template Version Id
  required final pulumi.Input<String> solutionTemplateVersionId,

  /// App components spec
  required final pulumi.Input<dynamic> specification,

  /// State of solution instance
  required final pulumi.Input<String> state,

  /// Name of applicable target's display name
  required final pulumi.Input<String> targetDisplayName,

  /// Configuration on the line level across all solution template versions
  required final pulumi.Input<String> targetLevelConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'configuration': configuration,
      'errorDetails':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            errorDetails,
            (value) => value.toMap(),
          ),
      'externalValidationId': externalValidationId,
      'latestActionTrackingUri': latestActionTrackingUri,
      'provisioningState': provisioningState,
      'reviewId': reviewId,
      'revision': revision,
      'solutionDependencies':
          pulumi.Input.mapInputValue<
            List<SolutionDependencyResponse>,
            List<Map<String, dynamic>>
          >(
            solutionDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  SolutionDependencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'solutionInstanceName': solutionInstanceName,
      'solutionTemplateVersionId': solutionTemplateVersionId,
      'specification': specification,
      'state': state,
      'targetDisplayName': targetDisplayName,
      'targetLevelConfiguration': targetLevelConfiguration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      configuration: pulumi.decodeInput(
        map['configuration'],
        pulumi.decodeString,
      ),
      errorDetails: pulumi.decodeObjectInput(
        map['errorDetails'],
        ErrorDetailResponse.fromMap,
      ),
      externalValidationId: pulumi.decodeInput(
        map['externalValidationId'],
        pulumi.decodeString,
      ),
      latestActionTrackingUri: pulumi.decodeInput(
        map['latestActionTrackingUri'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reviewId: pulumi.decodeInput(map['reviewId'], pulumi.decodeString),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeInt),
      solutionDependencies: pulumi.decodeInput(
        map['solutionDependencies'],
        (value) =>
            pulumi.decodeObjectList(value, SolutionDependencyResponse.fromMap),
      ),
      solutionInstanceName: pulumi.decodeInput(
        map['solutionInstanceName'],
        pulumi.decodeString,
      ),
      solutionTemplateVersionId: pulumi.decodeInput(
        map['solutionTemplateVersionId'],
        pulumi.decodeString,
      ),
      specification: pulumi.decodeInput(map['specification'], (value) => value),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      targetDisplayName: pulumi.decodeInput(
        map['targetDisplayName'],
        pulumi.decodeString,
      ),
      targetLevelConfiguration: pulumi.decodeInput(
        map['targetLevelConfiguration'],
        pulumi.decodeString,
      ),
    );
  }
}
