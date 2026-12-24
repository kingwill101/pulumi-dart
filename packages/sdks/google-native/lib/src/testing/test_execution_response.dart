// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_response.dart';
import 'shard_response.dart';
import 'test_details_response.dart';
import 'test_specification_response.dart';
import 'tool_results_step_response.dart';

/// A single test executed in a single environment.
class const TestExecutionResponse({
  /// How the host machine(s) are configured.
  required final pulumi.Input<EnvironmentResponse> environment,

  /// Id of the containing TestMatrix.
  required final pulumi.Input<String> matrixId,

  /// The cloud project that owns the test execution.
  required final pulumi.Input<String> project,

  /// Details about the shard.
  required final pulumi.Input<ShardResponse> shard,

  /// Indicates the current progress of the test execution (e.g., FINISHED).
  required final pulumi.Input<String> state,

  /// Additional details about the running test.
  required final pulumi.Input<TestDetailsResponse> testDetails,

  /// How to run the test.
  required final pulumi.Input<TestSpecificationResponse> testSpecification,

  /// The time this test execution was initially created.
  required final pulumi.Input<String> timestamp,

  /// Where the results for this execution are written.
  required final pulumi.Input<ToolResultsStepResponse> toolResultsStep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment':
          pulumi.Input.mapInputValue<EnvironmentResponse, Map<String, dynamic>>(
            environment,
            (value) => value.toMap(),
          ),
      'matrixId': matrixId,
      'project': project,
      'shard': pulumi.Input.mapInputValue<ShardResponse, Map<String, dynamic>>(
        shard,
        (value) => value.toMap(),
      ),
      'state': state,
      'testDetails':
          pulumi.Input.mapInputValue<TestDetailsResponse, Map<String, dynamic>>(
            testDetails,
            (value) => value.toMap(),
          ),
      'testSpecification':
          pulumi.Input.mapInputValue<
            TestSpecificationResponse,
            Map<String, dynamic>
          >(testSpecification, (value) => value.toMap()),
      'timestamp': timestamp,
      'toolResultsStep':
          pulumi.Input.mapInputValue<
            ToolResultsStepResponse,
            Map<String, dynamic>
          >(toolResultsStep, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environment: pulumi.decodeObjectInput(
        map['environment'],
        EnvironmentResponse.fromMap,
      ),
      matrixId: pulumi.decodeInput(map['matrixId'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      shard: pulumi.decodeObjectInput(map['shard'], ShardResponse.fromMap),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      testDetails: pulumi.decodeObjectInput(
        map['testDetails'],
        TestDetailsResponse.fromMap,
      ),
      testSpecification: pulumi.decodeObjectInput(
        map['testSpecification'],
        TestSpecificationResponse.fromMap,
      ),
      timestamp: pulumi.decodeInput(map['timestamp'], pulumi.decodeString),
      toolResultsStep: pulumi.decodeObjectInput(
        map['toolResultsStep'],
        ToolResultsStepResponse.fromMap,
      ),
    );
  }
}
