// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_folder_intelligence_findings_summary_finding_summary.dart';

/// Result data returned by getControlFolderIntelligenceFindingsSummary.
class const GetControlFolderIntelligenceFindingsSummaryResult({
  final String? filter,

  /// The list of FindingSummary summaries. Structure is documented below.
  final List<GetControlFolderIntelligenceFindingsSummaryFindingSummary>?
  findingSummaries,
  final String? folder,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? resourceScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'findingSummaries': ?switch (findingSummaries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlFolderIntelligenceFindingsSummaryFindingSummary,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'folder': ?folder,
      'id': ?id,
      'location': ?location,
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
          GetControlFolderIntelligenceFindingsSummaryFindingSummary.fromMap,
        ),
      ),
      folder: pulumi.decodeOptional(map['folder'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      resourceScope: pulumi.decodeOptional(
        map['resourceScope'],
        pulumi.decodeString,
      ),
    );
  }
}
