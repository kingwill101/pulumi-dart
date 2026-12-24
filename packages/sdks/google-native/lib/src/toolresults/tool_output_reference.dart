// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_reference.dart';
import 'test_case_reference.dart';
import 'timestamp.dart';

/// A reference to a ToolExecution output file.
class const ToolOutputReference({
  /// The creation time of the file. - In response: present if set by create/update request - In create/update request: optional
  final pulumi.Input<Timestamp?>? creationTime,

  /// A FileReference to an output file. - In response: always set - In create/update request: always set
  final pulumi.Input<FileReference?>? output,

  /// The test case to which this output file belongs. - In response: present if set by create/update request - In create/update request: optional
  final pulumi.Input<TestCaseReference?>? testCase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime':
          ?pulumi.Input.mapOptionalInputValue<Timestamp, Map<String, dynamic>>(
            creationTime,
            (value) => value.toMap(),
          ),
      'output':
          ?pulumi.Input.mapOptionalInputValue<
            FileReference,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'testCase':
          ?pulumi.Input.mapOptionalInputValue<
            TestCaseReference,
            Map<String, dynamic>
          >(testCase, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeOptionalObjectInput(
        map['creationTime'],
        Timestamp.fromMap,
      ),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        FileReference.fromMap,
      ),
      testCase: pulumi.decodeOptionalObjectInput(
        map['testCase'],
        TestCaseReference.fromMap,
      ),
    );
  }
}
