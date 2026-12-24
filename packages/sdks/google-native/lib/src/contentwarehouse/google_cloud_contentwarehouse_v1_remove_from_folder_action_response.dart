// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the action responsible for remove a document from a specific folder.
class const GoogleCloudContentwarehouseV1RemoveFromFolderActionResponse({
  /// Condition of the action to be executed.
  required final pulumi.Input<String> condition,

  /// Name of the folder under which new document is to be added. Format: projects/{project_number}/locations/{location}/documents/{document_id}.
  required final pulumi.Input<String> folder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'condition': condition, 'folder': folder};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
    );
  }
}
