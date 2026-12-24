// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'insight_properties.dart';

/// {@template pulumi_impact_insight_args_doc}
/// The set of arguments for Insight.
/// {@endtemplate}
/// {@macro pulumi_impact_insight_args_doc}
class const InsightArgs({
  /// Name of the insight
  final pulumi.Input<String?>? insightName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<InsightProperties?>? properties,

  /// workloadImpact resource
  required final pulumi.Input<String> workloadImpactName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'insightName': ?insightName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            InsightProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'workloadImpactName': workloadImpactName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      insightName: pulumi.decodeOptionalInput(
        map['insightName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        InsightProperties.fromMap,
      ),
      workloadImpactName: pulumi.decodeInput(
        map['workloadImpactName'],
        pulumi.decodeString,
      ),
    );
  }
}
