// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAiReasoningEngineQuery.
class const GetAiReasoningEngineQueryResult({
  final String? classMethod,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? input,

  /// The JSON-serialized output resulting from the query.
  final String? output,
  final String? project,
  final String? reasoningEngineId,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classMethod': ?classMethod,
      'id': ?id,
      'input': ?input,
      'output': ?output,
      'project': ?project,
      'reasoningEngineId': ?reasoningEngineId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classMethod: pulumi.decodeOptional(
        map['classMethod'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      input: pulumi.decodeOptional(map['input'], pulumi.decodeString),
      output: pulumi.decodeOptional(map['output'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      reasoningEngineId: pulumi.decodeOptional(
        map['reasoningEngineId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
