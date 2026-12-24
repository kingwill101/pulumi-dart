// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency_response.dart';
import 'execute_pipeline_activity_policy_response.dart';
import 'pipeline_reference_response.dart';
import 'user_property_response.dart';

/// Execute pipeline activity.
class const ExecutePipelineActivityResponse({
  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// Pipeline parameters.
  final pulumi.Input<dynamic>? parameters,

  /// Pipeline reference.
  required final pulumi.Input<PipelineReferenceResponse> pipeline,

  /// Execute pipeline activity policy.
  final pulumi.Input<ExecutePipelineActivityPolicyResponse?>? policy,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// Type of activity.
  /// Expected value is 'ExecutePipeline'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,

  /// Defines whether activity execution will wait for the dependent pipeline execution to finish. Default is false.
  final pulumi.Input<bool?>? waitOnCompletion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'parameters': ?parameters,
      'pipeline':
          pulumi.Input.mapInputValue<
            PipelineReferenceResponse,
            Map<String, dynamic>
          >(pipeline, (value) => value.toMap()),
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ExecutePipelineActivityPolicyResponse,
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
      'waitOnCompletion': ?waitOnCompletion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) =>
            pulumi.decodeObjectList(value, ActivityDependencyResponse.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => value,
      ),
      pipeline: pulumi.decodeObjectInput(
        map['pipeline'],
        PipelineReferenceResponse.fromMap,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ExecutePipelineActivityPolicyResponse.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserPropertyResponse.fromMap),
      ),
      waitOnCompletion: pulumi.decodeOptionalInput(
        map['waitOnCompletion'],
        pulumi.decodeBool,
      ),
    );
  }
}
