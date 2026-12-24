// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_control_organization_intelligence_findings_summary_get_control_organization_intelligence_findings_summary_args_doc}
/// Arguments for getControlOrganizationIntelligenceFindingsSummary.
/// {@endtemplate}
/// {@macro pulumi_storage_get_control_organization_intelligence_findings_summary_get_control_organization_intelligence_findings_summary_args_doc}
class const GetControlOrganizationIntelligenceFindingsSummaryArgs({
  /// The filter expression. Supports filtering by FindingType.
  final pulumi.Input<String?>? filter,

  /// The location of the intelligence findings summary. Currently default value is global and users cannot use for input for now.
  final pulumi.Input<String?>? location,

  /// The ID of the Google Cloud Organization.
  required final pulumi.Input<String> organization,

  /// Determines the granularity of the findings when the parent is an organization or folder. Only supported when parent is an organization or folder. Possible values are PARENT and PROJECT. Default value is PARENT.
  final pulumi.Input<String?>? resourceScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'location': ?location,
      'organization': organization,
      'resourceScope': ?resourceScope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      resourceScope: pulumi.decodeOptionalInput(
        map['resourceScope'],
        pulumi.decodeString,
      ),
    );
  }
}
