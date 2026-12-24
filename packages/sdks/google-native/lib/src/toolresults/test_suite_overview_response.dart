// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response.dart';
import 'file_reference_response.dart';

/// A summary of a test suite result either parsed from XML or uploaded directly by a user. Note: the API related comments are for StepService only. This message is also being used in ExecutionService in a read only mode for the corresponding step.
class const TestSuiteOverviewResponse({
  /// Elapsed time of test suite.
  required final pulumi.Input<DurationResponse> elapsedTime,

  /// Number of test cases in error, typically set by the service by parsing the xml_source. - In create/response: always set - In update request: never
  required final pulumi.Input<int> errorCount,

  /// Number of failed test cases, typically set by the service by parsing the xml_source. May also be set by the user. - In create/response: always set - In update request: never
  required final pulumi.Input<int> failureCount,

  /// Number of flaky test cases, set by the service by rolling up flaky test attempts. Present only for rollup test suite overview at environment level. A step cannot have flaky test cases.
  required final pulumi.Input<int> flakyCount,

  /// The name of the test suite. - In create/response: always set - In update request: never
  required final pulumi.Input<String> name,

  /// Number of test cases not run, typically set by the service by parsing the xml_source. - In create/response: always set - In update request: never
  required final pulumi.Input<int> skippedCount,

  /// Number of test cases, typically set by the service by parsing the xml_source. - In create/response: always set - In update request: never
  required final pulumi.Input<int> totalCount,

  /// If this test suite was parsed from XML, this is the URI where the original XML file is stored. Note: Multiple test suites can share the same xml_source Returns INVALID_ARGUMENT if the uri format is not supported. - In create/response: optional - In update request: never
  required final pulumi.Input<FileReferenceResponse> xmlSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elapsedTime':
          pulumi.Input.mapInputValue<DurationResponse, Map<String, dynamic>>(
            elapsedTime,
            (value) => value.toMap(),
          ),
      'errorCount': errorCount,
      'failureCount': failureCount,
      'flakyCount': flakyCount,
      'name': name,
      'skippedCount': skippedCount,
      'totalCount': totalCount,
      'xmlSource':
          pulumi.Input.mapInputValue<
            FileReferenceResponse,
            Map<String, dynamic>
          >(xmlSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elapsedTime: pulumi.decodeObjectInput(
        map['elapsedTime'],
        DurationResponse.fromMap,
      ),
      errorCount: pulumi.decodeInput(map['errorCount'], pulumi.decodeInt),
      failureCount: pulumi.decodeInput(map['failureCount'], pulumi.decodeInt),
      flakyCount: pulumi.decodeInput(map['flakyCount'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      skippedCount: pulumi.decodeInput(map['skippedCount'], pulumi.decodeInt),
      totalCount: pulumi.decodeInput(map['totalCount'], pulumi.decodeInt),
      xmlSource: pulumi.decodeObjectInput(
        map['xmlSource'],
        FileReferenceResponse.fromMap,
      ),
    );
  }
}
