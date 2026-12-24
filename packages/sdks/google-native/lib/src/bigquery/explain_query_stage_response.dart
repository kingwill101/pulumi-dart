// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'explain_query_step_response.dart';

class const ExplainQueryStageResponse({
  /// Number of parallel input segments completed.
  required final pulumi.Input<String> completedParallelInputs,

  /// Milliseconds the average shard spent on CPU-bound tasks.
  required final pulumi.Input<String> computeMsAvg,

  /// Milliseconds the slowest shard spent on CPU-bound tasks.
  required final pulumi.Input<String> computeMsMax,

  /// Relative amount of time the average shard spent on CPU-bound tasks.
  required final pulumi.Input<double> computeRatioAvg,

  /// Relative amount of time the slowest shard spent on CPU-bound tasks.
  required final pulumi.Input<double> computeRatioMax,

  /// Stage end time represented as milliseconds since epoch.
  required final pulumi.Input<String> endMs,

  /// IDs for stages that are inputs to this stage.
  required final pulumi.Input<List<String>> inputStages,

  /// Human-readable name for stage.
  required final pulumi.Input<String> name,

  /// Number of parallel input segments to be processed.
  required final pulumi.Input<String> parallelInputs,

  /// Milliseconds the average shard spent reading input.
  required final pulumi.Input<String> readMsAvg,

  /// Milliseconds the slowest shard spent reading input.
  required final pulumi.Input<String> readMsMax,

  /// Relative amount of time the average shard spent reading input.
  required final pulumi.Input<double> readRatioAvg,

  /// Relative amount of time the slowest shard spent reading input.
  required final pulumi.Input<double> readRatioMax,

  /// Number of records read into the stage.
  required final pulumi.Input<String> recordsRead,

  /// Number of records written by the stage.
  required final pulumi.Input<String> recordsWritten,

  /// Total number of bytes written to shuffle.
  required final pulumi.Input<String> shuffleOutputBytes,

  /// Total number of bytes written to shuffle and spilled to disk.
  required final pulumi.Input<String> shuffleOutputBytesSpilled,

  /// Slot-milliseconds used by the stage.
  required final pulumi.Input<String> slotMs,

  /// Stage start time represented as milliseconds since epoch.
  required final pulumi.Input<String> startMs,

  /// Current status for the stage.
  required final pulumi.Input<String> status,

  /// List of operations within the stage in dependency order (approximately chronological).
  required final pulumi.Input<List<ExplainQueryStepResponse>> steps,

  /// Milliseconds the average shard spent waiting to be scheduled.
  required final pulumi.Input<String> waitMsAvg,

  /// Milliseconds the slowest shard spent waiting to be scheduled.
  required final pulumi.Input<String> waitMsMax,

  /// Relative amount of time the average shard spent waiting to be scheduled.
  required final pulumi.Input<double> waitRatioAvg,

  /// Relative amount of time the slowest shard spent waiting to be scheduled.
  required final pulumi.Input<double> waitRatioMax,

  /// Milliseconds the average shard spent on writing output.
  required final pulumi.Input<String> writeMsAvg,

  /// Milliseconds the slowest shard spent on writing output.
  required final pulumi.Input<String> writeMsMax,

  /// Relative amount of time the average shard spent on writing output.
  required final pulumi.Input<double> writeRatioAvg,

  /// Relative amount of time the slowest shard spent on writing output.
  required final pulumi.Input<double> writeRatioMax,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completedParallelInputs': completedParallelInputs,
      'computeMsAvg': computeMsAvg,
      'computeMsMax': computeMsMax,
      'computeRatioAvg': computeRatioAvg,
      'computeRatioMax': computeRatioMax,
      'endMs': endMs,
      'inputStages': inputStages,
      'name': name,
      'parallelInputs': parallelInputs,
      'readMsAvg': readMsAvg,
      'readMsMax': readMsMax,
      'readRatioAvg': readRatioAvg,
      'readRatioMax': readRatioMax,
      'recordsRead': recordsRead,
      'recordsWritten': recordsWritten,
      'shuffleOutputBytes': shuffleOutputBytes,
      'shuffleOutputBytesSpilled': shuffleOutputBytesSpilled,
      'slotMs': slotMs,
      'startMs': startMs,
      'status': status,
      'steps':
          pulumi.Input.mapInputValue<
            List<ExplainQueryStepResponse>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  ExplainQueryStepResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'waitMsAvg': waitMsAvg,
      'waitMsMax': waitMsMax,
      'waitRatioAvg': waitRatioAvg,
      'waitRatioMax': waitRatioMax,
      'writeMsAvg': writeMsAvg,
      'writeMsMax': writeMsMax,
      'writeRatioAvg': writeRatioAvg,
      'writeRatioMax': writeRatioMax,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completedParallelInputs: pulumi.decodeInput(
        map['completedParallelInputs'],
        pulumi.decodeString,
      ),
      computeMsAvg: pulumi.decodeInput(
        map['computeMsAvg'],
        pulumi.decodeString,
      ),
      computeMsMax: pulumi.decodeInput(
        map['computeMsMax'],
        pulumi.decodeString,
      ),
      computeRatioAvg: pulumi.decodeInput(
        map['computeRatioAvg'],
        pulumi.decodeNumber,
      ),
      computeRatioMax: pulumi.decodeInput(
        map['computeRatioMax'],
        pulumi.decodeNumber,
      ),
      endMs: pulumi.decodeInput(map['endMs'], pulumi.decodeString),
      inputStages: pulumi.decodeInput(
        map['inputStages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parallelInputs: pulumi.decodeInput(
        map['parallelInputs'],
        pulumi.decodeString,
      ),
      readMsAvg: pulumi.decodeInput(map['readMsAvg'], pulumi.decodeString),
      readMsMax: pulumi.decodeInput(map['readMsMax'], pulumi.decodeString),
      readRatioAvg: pulumi.decodeInput(
        map['readRatioAvg'],
        pulumi.decodeNumber,
      ),
      readRatioMax: pulumi.decodeInput(
        map['readRatioMax'],
        pulumi.decodeNumber,
      ),
      recordsRead: pulumi.decodeInput(map['recordsRead'], pulumi.decodeString),
      recordsWritten: pulumi.decodeInput(
        map['recordsWritten'],
        pulumi.decodeString,
      ),
      shuffleOutputBytes: pulumi.decodeInput(
        map['shuffleOutputBytes'],
        pulumi.decodeString,
      ),
      shuffleOutputBytesSpilled: pulumi.decodeInput(
        map['shuffleOutputBytesSpilled'],
        pulumi.decodeString,
      ),
      slotMs: pulumi.decodeInput(map['slotMs'], pulumi.decodeString),
      startMs: pulumi.decodeInput(map['startMs'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) =>
            pulumi.decodeObjectList(value, ExplainQueryStepResponse.fromMap),
      ),
      waitMsAvg: pulumi.decodeInput(map['waitMsAvg'], pulumi.decodeString),
      waitMsMax: pulumi.decodeInput(map['waitMsMax'], pulumi.decodeString),
      waitRatioAvg: pulumi.decodeInput(
        map['waitRatioAvg'],
        pulumi.decodeNumber,
      ),
      waitRatioMax: pulumi.decodeInput(
        map['waitRatioMax'],
        pulumi.decodeNumber,
      ),
      writeMsAvg: pulumi.decodeInput(map['writeMsAvg'], pulumi.decodeString),
      writeMsMax: pulumi.decodeInput(map['writeMsMax'], pulumi.decodeString),
      writeRatioAvg: pulumi.decodeInput(
        map['writeRatioAvg'],
        pulumi.decodeNumber,
      ),
      writeRatioMax: pulumi.decodeInput(
        map['writeRatioMax'],
        pulumi.decodeNumber,
      ),
    );
  }
}
