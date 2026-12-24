// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_impact_get_insight_args_doc}
/// Arguments for getInsight.
/// {@endtemplate}
/// {@macro pulumi_impact_get_insight_args_doc}
class const GetInsightArgs({
  /// Name of the insight
  required final pulumi.Input<String> insightName,

  /// workloadImpact resource
  required final pulumi.Input<String> workloadImpactName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'insightName': insightName,
      'workloadImpactName': workloadImpactName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      insightName: pulumi.decodeInput(map['insightName'], pulumi.decodeString),
      workloadImpactName: pulumi.decodeInput(
        map['workloadImpactName'],
        pulumi.decodeString,
      ),
    );
  }
}
