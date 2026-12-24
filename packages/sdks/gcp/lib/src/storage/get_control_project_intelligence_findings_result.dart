// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_findings_finding.dart';

/// Result data returned by getControlProjectIntelligenceFindings.
class const GetControlProjectIntelligenceFindingsResult({
  final String? filter,

  /// The list of intelligence findings. Structure is documented below.
  final List<GetControlProjectIntelligenceFindingsFinding>? findings,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final int? pageSize,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'findings': ?switch (findings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlProjectIntelligenceFindingsFinding,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'pageSize': ?pageSize,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      findings: pulumi.decodeOptional(
        map['findings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingsFinding.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      pageSize: pulumi.decodeOptional(map['pageSize'], pulumi.decodeInt),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
