// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'expression_root_response.dart';

/// Result data returned by listWorkflowRunActionRepetitionExpressionTraces.
class const ListWorkflowRunActionRepetitionExpressionTracesResult({
  final List<ExpressionRootResponse>? inputs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputs': ?switch (inputs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ExpressionRootResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputs: pulumi.decodeOptional(
        map['inputs'],
        (value) =>
            pulumi.decodeObjectList(value, ExpressionRootResponse.fromMap),
      ),
    );
  }
}
