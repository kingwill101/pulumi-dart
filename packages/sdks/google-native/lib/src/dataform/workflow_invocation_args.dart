// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invocation_config.dart';

/// {@template pulumi_dataform_v1beta1_workflow_invocation_args_doc}
/// The set of arguments for WorkflowInvocation.
/// {@endtemplate}
/// {@macro pulumi_dataform_v1beta1_workflow_invocation_args_doc}
class const WorkflowInvocationArgs({
  /// Immutable. The name of the compilation result to use for this invocation. Must be in the format `projects/*/locations/*/repositories/*/compilationResults/*`.
  final pulumi.Input<String?>? compilationResult,

  /// Immutable. If left unset, a default InvocationConfig will be used.
  final pulumi.Input<InvocationConfig?>? invocationConfig,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> repositoryId,

  /// Immutable. The name of the workflow config to invoke. Must be in the format `projects/*/locations/*/repositories/*/workflowConfigs/*`.
  final pulumi.Input<String?>? workflowConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compilationResult': ?compilationResult,
      'invocationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InvocationConfig,
            Map<String, dynamic>
          >(invocationConfig, (value) => value.toMap()),
      'location': ?location,
      'project': ?project,
      'repositoryId': repositoryId,
      'workflowConfig': ?workflowConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compilationResult: pulumi.decodeOptionalInput(
        map['compilationResult'],
        pulumi.decodeString,
      ),
      invocationConfig: pulumi.decodeOptionalObjectInput(
        map['invocationConfig'],
        InvocationConfig.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      workflowConfig: pulumi.decodeOptionalInput(
        map['workflowConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
