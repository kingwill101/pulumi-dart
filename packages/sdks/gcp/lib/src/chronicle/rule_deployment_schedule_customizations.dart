// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleDeploymentScheduleCustomizations({
  /// Indicates whether to add additional delays and runs to rules to ensure
  /// enrichment completeness, with the trade-off of more late-arriving detections.
  final pulumi.Input<bool?>? ensureEnrichmentCompleteness,

  /// Delay the first rule execution run to account for late-arriving data.
  final pulumi.Input<String?>? lateArrivingDataAdjustment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ensureEnrichmentCompleteness': ?ensureEnrichmentCompleteness,
      'lateArrivingDataAdjustment': ?lateArrivingDataAdjustment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ensureEnrichmentCompleteness: pulumi.decodeOptionalInput(
        map['ensureEnrichmentCompleteness'],
        pulumi.decodeBool,
      ),
      lateArrivingDataAdjustment: pulumi.decodeOptionalInput(
        map['lateArrivingDataAdjustment'],
        pulumi.decodeString,
      ),
    );
  }
}
