// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_organization_intelligence_findings_summary_finding_summary_summary_detail.dart';

class const GetControlOrganizationIntelligenceFindingsSummaryFindingSummary({
  /// The category of the finding.
  required final pulumi.Input<String> category,

  /// The creation time of the earliest finding that this summary is based on.
  required final pulumi.Input<String> createTime,

  /// Severity of the finding.
  required final pulumi.Input<String> severity,

  /// The SummaryDetails resources. Structure is documented below.
  required final pulumi.Input<
    List<
      GetControlOrganizationIntelligenceFindingsSummaryFindingSummarySummaryDetail
    >
  >
  summaryDetails,

  /// The fully qualified Cloud resource name for which this summary was generated.
  required final pulumi.Input<String> targetResource,

  /// The type of finding.
  required final pulumi.Input<String> type,

  /// The time of the most recent update among all the findings that this summary is based on.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'createTime': createTime,
      'severity': severity,
      'summaryDetails':
          pulumi.Input.mapInputValue<
            List<
              GetControlOrganizationIntelligenceFindingsSummaryFindingSummarySummaryDetail
            >,
            List<Map<String, dynamic>>
          >(
            summaryDetails,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlOrganizationIntelligenceFindingsSummaryFindingSummarySummaryDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetResource': targetResource,
      'type': type,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      summaryDetails: pulumi.decodeInput(
        map['summaryDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlOrganizationIntelligenceFindingsSummaryFindingSummarySummaryDetail
              .fromMap,
        ),
      ),
      targetResource: pulumi.decodeInput(
        map['targetResource'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
