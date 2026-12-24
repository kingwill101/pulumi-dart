// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vertex_get_ai_reasoning_engine_query_get_ai_reasoning_engine_query_args_doc}
/// Arguments for getAiReasoningEngineQuery.
/// {@endtemplate}
/// {@macro pulumi_vertex_get_ai_reasoning_engine_query_get_ai_reasoning_engine_query_args_doc}
class const GetAiReasoningEngineQueryArgs({
  /// Class method to be used for the query. It is optional and defaults to "query" if unspecified.
  final pulumi.Input<String?>? classMethod,

  /// Input content provided by users in JSON object format. Examples include text query, function calling parameters, media bytes, etc..
  final pulumi.Input<String?>? input,

  /// The ID of the project in which the resource belongs. If it is not provided, the provider default project is used.
  final pulumi.Input<String?>? project,

  /// The ID of the Vertex AI Reasoning Engine to query.
  ///
  /// - - -
  required final pulumi.Input<String> reasoningEngineId,

  /// The location of the resource.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classMethod': ?classMethod,
      'input': ?input,
      'project': ?project,
      'reasoningEngineId': reasoningEngineId,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classMethod: pulumi.decodeOptionalInput(
        map['classMethod'],
        pulumi.decodeString,
      ),
      input: pulumi.decodeOptionalInput(map['input'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reasoningEngineId: pulumi.decodeInput(
        map['reasoningEngineId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
