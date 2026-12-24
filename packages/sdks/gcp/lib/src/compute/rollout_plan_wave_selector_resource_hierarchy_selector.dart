// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RolloutPlanWaveSelectorResourceHierarchySelector({
  /// Format: "folders/{folder_id}"
  final pulumi.Input<List<String>?>? includedFolders,

  /// Format: "organizations/{organization_id}"
  final pulumi.Input<List<String>?>? includedOrganizations,

  /// Format: "projects/{project_id}"
  final pulumi.Input<List<String>?>? includedProjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includedFolders': ?includedFolders,
      'includedOrganizations': ?includedOrganizations,
      'includedProjects': ?includedProjects,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includedFolders: pulumi.decodeOptionalInput(
        map['includedFolders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedOrganizations: pulumi.decodeOptionalInput(
        map['includedOrganizations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedProjects: pulumi.decodeOptionalInput(
        map['includedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
