// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_proto_response.dart';

class const JobStatusResponse({
  /// Final error result of the job. If present, indicates that the job has completed and was unsuccessful.
  required final pulumi.Input<ErrorProtoResponse> errorResult,

  /// The first errors encountered during the running of the job. The final message includes the number of errors that caused the process to stop. Errors here do not necessarily mean that the job has completed or was unsuccessful.
  required final pulumi.Input<List<ErrorProtoResponse>> errors,

  /// Running state of the job.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorResult':
          pulumi.Input.mapInputValue<ErrorProtoResponse, Map<String, dynamic>>(
            errorResult,
            (value) => value.toMap(),
          ),
      'errors':
          pulumi.Input.mapInputValue<
            List<ErrorProtoResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  ErrorProtoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorResult: pulumi.decodeObjectInput(
        map['errorResult'],
        ErrorProtoResponse.fromMap,
      ),
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, ErrorProtoResponse.fromMap),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
