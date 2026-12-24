// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Output-only, Beta] Training options used by this training run. These options are mutable for subsequent training runs. Default values are explicitly stored for options not specified in the input query of the first training run. For subsequent training runs, any option not explicitly specified in the input query will be copied from the previous training run.
class const BqmlTrainingRunTrainingOptions({
  final pulumi.Input<bool?>? earlyStop,
  final pulumi.Input<double?>? l1Reg,
  final pulumi.Input<double?>? l2Reg,
  final pulumi.Input<double?>? learnRate,
  final pulumi.Input<String?>? learnRateStrategy,
  final pulumi.Input<double?>? lineSearchInitLearnRate,
  final pulumi.Input<String?>? maxIteration,
  final pulumi.Input<double?>? minRelProgress,
  final pulumi.Input<bool?>? warmStart,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'earlyStop': ?earlyStop,
      'l1Reg': ?l1Reg,
      'l2Reg': ?l2Reg,
      'learnRate': ?learnRate,
      'learnRateStrategy': ?learnRateStrategy,
      'lineSearchInitLearnRate': ?lineSearchInitLearnRate,
      'maxIteration': ?maxIteration,
      'minRelProgress': ?minRelProgress,
      'warmStart': ?warmStart,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      earlyStop: pulumi.decodeOptionalInput(
        map['earlyStop'],
        pulumi.decodeBool,
      ),
      l1Reg: pulumi.decodeOptionalInput(map['l1Reg'], pulumi.decodeNumber),
      l2Reg: pulumi.decodeOptionalInput(map['l2Reg'], pulumi.decodeNumber),
      learnRate: pulumi.decodeOptionalInput(
        map['learnRate'],
        pulumi.decodeNumber,
      ),
      learnRateStrategy: pulumi.decodeOptionalInput(
        map['learnRateStrategy'],
        pulumi.decodeString,
      ),
      lineSearchInitLearnRate: pulumi.decodeOptionalInput(
        map['lineSearchInitLearnRate'],
        pulumi.decodeNumber,
      ),
      maxIteration: pulumi.decodeOptionalInput(
        map['maxIteration'],
        pulumi.decodeString,
      ),
      minRelProgress: pulumi.decodeOptionalInput(
        map['minRelProgress'],
        pulumi.decodeNumber,
      ),
      warmStart: pulumi.decodeOptionalInput(
        map['warmStart'],
        pulumi.decodeBool,
      ),
    );
  }
}
