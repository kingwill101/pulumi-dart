// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Output-only, Beta] Training options used by this training run. These options are mutable for subsequent training runs. Default values are explicitly stored for options not specified in the input query of the first training run. For subsequent training runs, any option not explicitly specified in the input query will be copied from the previous training run.
class const BqmlTrainingRunTrainingOptionsResponse({
  required final pulumi.Input<bool> earlyStop,
  required final pulumi.Input<double> l1Reg,
  required final pulumi.Input<double> l2Reg,
  required final pulumi.Input<double> learnRate,
  required final pulumi.Input<String> learnRateStrategy,
  required final pulumi.Input<double> lineSearchInitLearnRate,
  required final pulumi.Input<String> maxIteration,
  required final pulumi.Input<double> minRelProgress,
  required final pulumi.Input<bool> warmStart,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'earlyStop': earlyStop,
      'l1Reg': l1Reg,
      'l2Reg': l2Reg,
      'learnRate': learnRate,
      'learnRateStrategy': learnRateStrategy,
      'lineSearchInitLearnRate': lineSearchInitLearnRate,
      'maxIteration': maxIteration,
      'minRelProgress': minRelProgress,
      'warmStart': warmStart,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      earlyStop: pulumi.decodeInput(map['earlyStop'], pulumi.decodeBool),
      l1Reg: pulumi.decodeInput(map['l1Reg'], pulumi.decodeNumber),
      l2Reg: pulumi.decodeInput(map['l2Reg'], pulumi.decodeNumber),
      learnRate: pulumi.decodeInput(map['learnRate'], pulumi.decodeNumber),
      learnRateStrategy: pulumi.decodeInput(
        map['learnRateStrategy'],
        pulumi.decodeString,
      ),
      lineSearchInitLearnRate: pulumi.decodeInput(
        map['lineSearchInitLearnRate'],
        pulumi.decodeNumber,
      ),
      maxIteration: pulumi.decodeInput(
        map['maxIteration'],
        pulumi.decodeString,
      ),
      minRelProgress: pulumi.decodeInput(
        map['minRelProgress'],
        pulumi.decodeNumber,
      ),
      warmStart: pulumi.decodeInput(map['warmStart'], pulumi.decodeBool),
    );
  }
}
