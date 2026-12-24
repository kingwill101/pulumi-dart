// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interval_response.dart';
import 'invocation_config_response.dart';

/// Result data returned by getWorkflowInvocation.
class const GetWorkflowInvocationResult({
  /// Immutable. The name of the compilation result to use for this invocation. Must be in the format `projects/*/locations/*/repositories/*/compilationResults/*`.
  final String? compilationResult,

  /// Immutable. If left unset, a default InvocationConfig will be used.
  final InvocationConfigResponse? invocationConfig,

  /// This workflow invocation's timing details.
  final IntervalResponse? invocationTiming,

  /// The workflow invocation's name.
  final String? name,

  /// The resolved compilation result that was used to create this invocation. Will be in the format `projects/*/locations/*/repositories/*/compilationResults/*`.
  final String? resolvedCompilationResult,

  /// This workflow invocation's current state.
  final String? state,

  /// Immutable. The name of the workflow config to invoke. Must be in the format `projects/*/locations/*/repositories/*/workflowConfigs/*`.
  final String? workflowConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compilationResult': ?compilationResult,
      'invocationConfig': ?invocationConfig?.toMap(),
      'invocationTiming': ?invocationTiming?.toMap(),
      'name': ?name,
      'resolvedCompilationResult': ?resolvedCompilationResult,
      'state': ?state,
      'workflowConfig': ?workflowConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compilationResult: pulumi.decodeOptional(
        map['compilationResult'],
        pulumi.decodeString,
      ),
      invocationConfig: pulumi.decodeNullableObject(
        map['invocationConfig'],
        InvocationConfigResponse.fromMap,
      ),
      invocationTiming: pulumi.decodeNullableObject(
        map['invocationTiming'],
        IntervalResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resolvedCompilationResult: pulumi.decodeOptional(
        map['resolvedCompilationResult'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      workflowConfig: pulumi.decodeOptional(
        map['workflowConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
