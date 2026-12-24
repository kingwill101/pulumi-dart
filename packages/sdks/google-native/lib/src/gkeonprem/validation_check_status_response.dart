// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'validation_check_result_response.dart';

/// ValidationCheckStatus defines the detailed validation check status.
class const ValidationCheckStatusResponse({
  /// Individual checks which failed as part of the Preflight check execution.
  required final pulumi.Input<List<ValidationCheckResultResponse>> result,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'result':
          pulumi.Input.mapInputValue<
            List<ValidationCheckResultResponse>,
            List<Map<String, dynamic>>
          >(
            result,
            (value) =>
                pulumi.Input.encodeList<
                  ValidationCheckResultResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      result: pulumi.decodeInput(
        map['result'],
        (value) => pulumi.decodeObjectList(
          value,
          ValidationCheckResultResponse.fromMap,
        ),
      ),
    );
  }
}
