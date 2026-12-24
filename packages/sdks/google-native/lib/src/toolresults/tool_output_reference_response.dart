// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_reference_response.dart';
import 'test_case_reference_response.dart';
import 'timestamp_response.dart';

/// A reference to a ToolExecution output file.
class const ToolOutputReferenceResponse({
  /// The creation time of the file. - In response: present if set by create/update request - In create/update request: optional
  required final pulumi.Input<TimestampResponse> creationTime,

  /// A FileReference to an output file. - In response: always set - In create/update request: always set
  required final pulumi.Input<FileReferenceResponse> output,

  /// The test case to which this output file belongs. - In response: present if set by create/update request - In create/update request: optional
  required final pulumi.Input<TestCaseReferenceResponse> testCase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime':
          pulumi.Input.mapInputValue<TimestampResponse, Map<String, dynamic>>(
            creationTime,
            (value) => value.toMap(),
          ),
      'output':
          pulumi.Input.mapInputValue<
            FileReferenceResponse,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'testCase':
          pulumi.Input.mapInputValue<
            TestCaseReferenceResponse,
            Map<String, dynamic>
          >(testCase, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeObjectInput(
        map['creationTime'],
        TimestampResponse.fromMap,
      ),
      output: pulumi.decodeObjectInput(
        map['output'],
        FileReferenceResponse.fromMap,
      ),
      testCase: pulumi.decodeObjectInput(
        map['testCase'],
        TestCaseReferenceResponse.fromMap,
      ),
    );
  }
}
