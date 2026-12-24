// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2PolicyOrchestratorForOrganizationOrchestrationScopeSelectorResourceHierarchySelector({
  /// Optional. Names of the folders in scope.
  /// Format: `folders/{folder_id}`
  final pulumi.Input<List<String>?>? includedFolders,

  /// Optional. Names of the projects in scope.
  /// Format: `projects/{project_number}`
  final pulumi.Input<List<String>?>? includedProjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includedFolders': ?includedFolders,
      'includedProjects': ?includedProjects,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includedFolders: pulumi.decodeOptionalInput(
        map['includedFolders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedProjects: pulumi.decodeOptionalInput(
        map['includedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
