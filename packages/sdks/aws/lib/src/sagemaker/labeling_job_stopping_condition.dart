// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LabelingJobStoppingCondition({
  /// Maximum number of objects that can be labeled by human workers.
  required final pulumi.Input<int> maxHumanLabeledObjectCount,

  /// Maximum number of input data objects that should be labeled.
  required final pulumi.Input<int> maxPercentageOfInputDatasetLabeled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxHumanLabeledObjectCount': maxHumanLabeledObjectCount,
      'maxPercentageOfInputDatasetLabeled': maxPercentageOfInputDatasetLabeled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxHumanLabeledObjectCount: pulumi.decodeInput(
        map['maxHumanLabeledObjectCount'],
        pulumi.decodeInt,
      ),
      maxPercentageOfInputDatasetLabeled: pulumi.decodeInput(
        map['maxPercentageOfInputDatasetLabeled'],
        pulumi.decodeInt,
      ),
    );
  }
}
