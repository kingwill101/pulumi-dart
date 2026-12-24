import 'package:pulumi/pulumi.dart' as pulumi;

/// A valid event source type.
enum EventSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  assessments("Assessments"),
  assessmentsSnapshot("AssessmentsSnapshot"),
  subAssessments("SubAssessments"),
  subAssessmentsSnapshot("SubAssessmentsSnapshot"),
  alerts("Alerts"),
  secureScores("SecureScores"),
  secureScoresSnapshot("SecureScoresSnapshot"),
  secureScoreControls("SecureScoreControls"),
  secureScoreControlsSnapshot("SecureScoreControlsSnapshot"),
  regulatoryComplianceAssessment("RegulatoryComplianceAssessment"),
  regulatoryComplianceAssessmentSnapshot(
    "RegulatoryComplianceAssessmentSnapshot",
  ),
  attackPaths("AttackPaths"),
  attackPathsSnapshot("AttackPathsSnapshot");

  static EventSource fromValue(String value) => switch (value) {
    "Assessments" => .assessments,
    "AssessmentsSnapshot" => .assessmentsSnapshot,
    "SubAssessments" => .subAssessments,
    "SubAssessmentsSnapshot" => .subAssessmentsSnapshot,
    "Alerts" => .alerts,
    "SecureScores" => .secureScores,
    "SecureScoresSnapshot" => .secureScoresSnapshot,
    "SecureScoreControls" => .secureScoreControls,
    "SecureScoreControlsSnapshot" => .secureScoreControlsSnapshot,
    "RegulatoryComplianceAssessment" => .regulatoryComplianceAssessment,
    "RegulatoryComplianceAssessmentSnapshot" =>
      .regulatoryComplianceAssessmentSnapshot,
    "AttackPaths" => .attackPaths,
    "AttackPathsSnapshot" => .attackPathsSnapshot,
    _ => throw ArgumentError('Unknown EventSource value: $value'),
  };
}
