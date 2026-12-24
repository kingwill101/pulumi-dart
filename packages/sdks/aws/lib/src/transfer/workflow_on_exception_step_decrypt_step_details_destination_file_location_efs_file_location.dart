// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowOnExceptionStepDecryptStepDetailsDestinationFileLocationEfsFileLocation({
  /// ID of the file system, assigned by Amazon EFS.
  final pulumi.Input<String?>? fileSystemId,

  /// Pathname for the folder being used by a workflow.
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fileSystemId': ?fileSystemId, 'path': ?path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemId: pulumi.decodeOptionalInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
