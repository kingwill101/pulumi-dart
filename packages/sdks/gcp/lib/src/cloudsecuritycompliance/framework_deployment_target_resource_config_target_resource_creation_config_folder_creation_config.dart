// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrameworkDeploymentTargetResourceConfigTargetResourceCreationConfigFolderCreationConfig({
  /// Display name of the folder to be created
  required final pulumi.Input<String> folderDisplayName,

  /// The parent of the folder to be created. It can be an organizations/{org} or
  /// folders/{folder}
  required final pulumi.Input<String> parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'folderDisplayName': folderDisplayName,
      'parent': parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folderDisplayName: pulumi.decodeInput(
        map['folderDisplayName'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
    );
  }
}
