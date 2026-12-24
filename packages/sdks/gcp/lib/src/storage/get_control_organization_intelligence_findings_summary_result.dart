// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_organization_intelligence_findings_summary_finding_summary.dart';

/// Result data returned by getControlOrganizationIntelligenceFindingsSummary.
class const GetControlOrganizationIntelligenceFindingsSummaryResult({
  final String? filter,

  /// The list of FindingSummary summaries. Structure is documented below.
  final List<GetControlOrganizationIntelligenceFindingsSummaryFindingSummary>?
  findingSummaries,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? organization,
  final String? resourceScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'findingSummaries': ?switch (findingSummaries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlOrganizationIntelligenceFindingsSummaryFindingSummary,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'organization': ?organization,
      'resourceScope': ?resourceScope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      findingSummaries: pulumi.decodeOptional(
        map['findingSummaries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlOrganizationIntelligenceFindingsSummaryFindingSummary
              .fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      organization: pulumi.decodeOptional(
        map['organization'],
        pulumi.decodeString,
      ),
      resourceScope: pulumi.decodeOptional(
        map['resourceScope'],
        pulumi.decodeString,
      ),
    );
  }
}
