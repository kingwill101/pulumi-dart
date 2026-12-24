// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the action responsible for adding document under a folder.
class const GoogleCloudContentwarehouseV1AddToFolderActionResponse({
  /// Names of the folder under which new document is to be added. Format: projects/{project_number}/locations/{location}/documents/{document_id}.
  required final pulumi.Input<List<String>> folders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'folders': folders};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folders: pulumi.decodeInput(
        map['folders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
