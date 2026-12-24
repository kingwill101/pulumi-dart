// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_info_response.dart';
import 'environment_matrix_response.dart';
import 'result_storage_response.dart';
import 'test_execution_response.dart';
import 'test_specification_response.dart';

/// Result data returned by getTestMatrix.
class const GetTestMatrixResult({
  /// Information about the client which invoked the test.
  final ClientInfoResponse? clientInfo,

  /// The devices the tests are being executed on.
  final EnvironmentMatrixResponse? environmentMatrix,

  /// If true, only a single attempt at most will be made to run each execution/shard in the matrix. Flaky test attempts are not affected. Normally, 2 or more attempts are made if a potential infrastructure issue is detected. This feature is for latency sensitive workloads. The incidence of execution failures may be significantly greater for fail-fast matrices and support is more limited because of that expectation.
  final bool? failFast,

  /// The number of times a TestExecution should be re-attempted if one or more of its test cases fail for any reason. The maximum number of reruns allowed is 10. Default is 0, which implies no reruns.
  final int? flakyTestAttempts,

  /// Describes why the matrix is considered invalid. Only useful for matrices in the INVALID state.
  final String? invalidMatrixDetails,

  /// Output Only. The overall outcome of the test. Only set when the test matrix state is FINISHED.
  final String? outcomeSummary,

  /// The cloud project that owns the test matrix.
  final String? project,

  /// Where the results for the matrix are written.
  final ResultStorageResponse? resultStorage,

  /// Indicates the current progress of the test matrix.
  final String? state,

  /// The list of test executions that the service creates for this matrix.
  final List<TestExecutionResponse>? testExecutions,

  /// Unique id set by the service.
  final String? testMatrixId,

  /// How to run the test.
  final TestSpecificationResponse? testSpecification,

  /// The time this test matrix was initially created.
  final String? timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientInfo': ?clientInfo?.toMap(),
      'environmentMatrix': ?environmentMatrix?.toMap(),
      'failFast': ?failFast,
      'flakyTestAttempts': ?flakyTestAttempts,
      'invalidMatrixDetails': ?invalidMatrixDetails,
      'outcomeSummary': ?outcomeSummary,
      'project': ?project,
      'resultStorage': ?resultStorage?.toMap(),
      'state': ?state,
      'testExecutions': ?switch (testExecutions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TestExecutionResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'testMatrixId': ?testMatrixId,
      'testSpecification': ?testSpecification?.toMap(),
      'timestamp': ?timestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientInfo: pulumi.decodeNullableObject(
        map['clientInfo'],
        ClientInfoResponse.fromMap,
      ),
      environmentMatrix: pulumi.decodeNullableObject(
        map['environmentMatrix'],
        EnvironmentMatrixResponse.fromMap,
      ),
      failFast: pulumi.decodeOptional(map['failFast'], pulumi.decodeBool),
      flakyTestAttempts: pulumi.decodeOptional(
        map['flakyTestAttempts'],
        pulumi.decodeInt,
      ),
      invalidMatrixDetails: pulumi.decodeOptional(
        map['invalidMatrixDetails'],
        pulumi.decodeString,
      ),
      outcomeSummary: pulumi.decodeOptional(
        map['outcomeSummary'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      resultStorage: pulumi.decodeNullableObject(
        map['resultStorage'],
        ResultStorageResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      testExecutions: pulumi.decodeOptional(
        map['testExecutions'],
        (value) =>
            pulumi.decodeObjectList(value, TestExecutionResponse.fromMap),
      ),
      testMatrixId: pulumi.decodeOptional(
        map['testMatrixId'],
        pulumi.decodeString,
      ),
      testSpecification: pulumi.decodeNullableObject(
        map['testSpecification'],
        TestSpecificationResponse.fromMap,
      ),
      timestamp: pulumi.decodeOptional(map['timestamp'], pulumi.decodeString),
    );
  }
}
