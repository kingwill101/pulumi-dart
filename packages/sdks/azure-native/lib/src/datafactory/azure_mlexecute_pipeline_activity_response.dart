// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency_response.dart';
import 'activity_policy_response.dart';
import 'linked_service_reference_response.dart';
import 'user_property_response.dart';

/// Azure ML Execute Pipeline activity.
class const AzureMLExecutePipelineActivityResponse({
  /// Whether to continue execution of other steps in the PipelineRun if a step fails. This information will be passed in the continueOnStepFailure property of the published pipeline execution request. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? continueOnStepFailure,

  /// Dictionary used for changing data path assignments without retraining. Values will be passed in the dataPathAssignments property of the published pipeline execution request. Type: object (or Expression with resultType object).
  final pulumi.Input<dynamic>? dataPathAssignments,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Run history experiment name of the pipeline run. This information will be passed in the ExperimentName property of the published pipeline execution request. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? experimentName,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? linkedServiceName,

  /// The parent Azure ML Service pipeline run id. This information will be passed in the ParentRunId property of the published pipeline execution request. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? mlParentRunId,

  /// ID of the published Azure ML pipeline endpoint. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? mlPipelineEndpointId,

  /// ID of the published Azure ML pipeline. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? mlPipelineId,

  /// Key,Value pairs to be passed to the published Azure ML pipeline endpoint. Keys must match the names of pipeline parameters defined in the published pipeline. Values will be passed in the ParameterAssignments property of the published pipeline execution request. Type: object with key value pairs (or Expression with resultType object).
  final pulumi.Input<dynamic>? mlPipelineParameters,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// Activity policy.
  final pulumi.Input<ActivityPolicyResponse?>? policy,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// Type of activity.
  /// Expected value is 'AzureMLExecutePipeline'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,

  /// Version of the published Azure ML pipeline endpoint. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continueOnStepFailure': ?continueOnStepFailure,
      'dataPathAssignments': ?dataPathAssignments,
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivityDependencyResponse>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  ActivityDependencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'experimentName': ?experimentName,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'mlParentRunId': ?mlParentRunId,
      'mlPipelineEndpointId': ?mlPipelineEndpointId,
      'mlPipelineId': ?mlPipelineId,
      'mlPipelineParameters': ?mlPipelineParameters,
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'state': ?state,
      'type': type,
      'userProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserPropertyResponse>,
            List<Map<String, dynamic>>
          >(
            userProperties,
            (value) =>
                pulumi.Input.encodeList<
                  UserPropertyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continueOnStepFailure: pulumi.decodeOptionalInput(
        map['continueOnStepFailure'],
        (value) => value,
      ),
      dataPathAssignments: pulumi.decodeOptionalInput(
        map['dataPathAssignments'],
        (value) => value,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) =>
            pulumi.decodeObjectList(value, ActivityDependencyResponse.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      experimentName: pulumi.decodeOptionalInput(
        map['experimentName'],
        (value) => value,
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      mlParentRunId: pulumi.decodeOptionalInput(
        map['mlParentRunId'],
        (value) => value,
      ),
      mlPipelineEndpointId: pulumi.decodeOptionalInput(
        map['mlPipelineEndpointId'],
        (value) => value,
      ),
      mlPipelineId: pulumi.decodeOptionalInput(
        map['mlPipelineId'],
        (value) => value,
      ),
      mlPipelineParameters: pulumi.decodeOptionalInput(
        map['mlPipelineParameters'],
        (value) => value,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicyResponse.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserPropertyResponse.fromMap),
      ),
      version: pulumi.decodeOptionalInput(map['version'], (value) => value),
    );
  }
}
