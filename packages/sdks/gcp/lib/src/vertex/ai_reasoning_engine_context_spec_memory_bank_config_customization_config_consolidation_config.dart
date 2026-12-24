// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigConsolidationConfig({
  /// Number of revisions to consider per candidate count.
  final pulumi.Input<int?>? revisionsPerCandidateCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'revisionsPerCandidateCount': ?revisionsPerCandidateCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      revisionsPerCandidateCount: pulumi.decodeOptionalInput(
        map['revisionsPerCandidateCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
