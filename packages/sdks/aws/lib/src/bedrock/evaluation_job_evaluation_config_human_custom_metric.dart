// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EvaluationJobEvaluationConfigHumanCustomMetric({
  /// Description of the metric.
  final pulumi.Input<String?>? description,

  /// Name of the metric.
  required final pulumi.Input<String> name,

  /// How the metric is rated. Valid values: `ThumbsUpDown`, `IndividualLikertScale`, `ComparisonLikertScale`, `ComparisonChoice`, `ComparisonRank`.
  required final pulumi.Input<String> ratingMethod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': name,
      'ratingMethod': ratingMethod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ratingMethod: pulumi.decodeInput(
        map['ratingMethod'],
        pulumi.decodeString,
      ),
    );
  }
}
