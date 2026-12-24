// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostic_condition_response.dart';

/// Describes conditions applicable to the Input, Output, or the job overall, that warrant customer attention.
class const DiagnosticsResponse({
  /// A collection of zero or more conditions applicable to the resource, or to the job overall, that warrant customer attention.
  required final pulumi.Input<List<DiagnosticConditionResponse>> conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<DiagnosticConditionResponse>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  DiagnosticConditionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, DiagnosticConditionResponse.fromMap),
      ),
    );
  }
}
