// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigGenerationConfigGenerationTriggerConfigGenerationRule({
  /// Optional. Specifies to trigger generation when the event count reaches this limit.
  final pulumi.Input<int?>? eventCount,

  /// Optional. Specifies to trigger generation at a fixed interval. The duration
  /// must have a minute-level granularity.
  final pulumi.Input<String?>? fixedInterval,

  /// Optional. Specifies to trigger generation if the stream is inactive for the
  /// specified duration after the most recent event. The duration must have a
  /// minute-level granularity.
  final pulumi.Input<String?>? idleDuration,

  /// Optional. Re-include the last N already-processed events in the next window.
  final pulumi.Input<int?>? overlapEventCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventCount': ?eventCount,
      'fixedInterval': ?fixedInterval,
      'idleDuration': ?idleDuration,
      'overlapEventCount': ?overlapEventCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventCount: pulumi.decodeOptionalInput(
        map['eventCount'],
        pulumi.decodeInt,
      ),
      fixedInterval: pulumi.decodeOptionalInput(
        map['fixedInterval'],
        pulumi.decodeString,
      ),
      idleDuration: pulumi.decodeOptionalInput(
        map['idleDuration'],
        pulumi.decodeString,
      ),
      overlapEventCount: pulumi.decodeOptionalInput(
        map['overlapEventCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
