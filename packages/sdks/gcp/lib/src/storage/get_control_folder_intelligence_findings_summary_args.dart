// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_control_folder_intelligence_findings_summary_get_control_folder_intelligence_findings_summary_args_doc}
/// Arguments for getControlFolderIntelligenceFindingsSummary.
/// {@endtemplate}
/// {@macro pulumi_storage_get_control_folder_intelligence_findings_summary_get_control_folder_intelligence_findings_summary_args_doc}
class const GetControlFolderIntelligenceFindingsSummaryArgs({
  /// The filter expression. Supports filtering by FindingType.
  final pulumi.Input<String?>? filter,

  /// The ID of the Google Cloud Folder.
  required final pulumi.Input<String> folder,

  /// The location of the intelligence findings summary. Currently default value is global and users cannot use for input for now.
  final pulumi.Input<String?>? location,

  /// Determines the granularity of the findings when the parent is an organization or folder. Only supported when parent is an organization or folder. Possible values are PARENT and PROJECT. Default value is PARENT.
  final pulumi.Input<String?>? resourceScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'folder': folder,
      'location': ?location,
      'resourceScope': ?resourceScope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceScope: pulumi.decodeOptionalInput(
        map['resourceScope'],
        pulumi.decodeString,
      ),
    );
  }
}
