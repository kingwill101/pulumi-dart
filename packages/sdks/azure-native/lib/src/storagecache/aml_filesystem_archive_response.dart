// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_filesystem_archive_response_status.dart';

/// Information about the AML file system archive
class const AmlFilesystemArchiveResponse({
  /// Lustre file system path to archive relative to the file system root.  Specify '/' to archive all modified data.
  required final pulumi.Input<String> filesystemPath,

  /// The status of the archive
  required final pulumi.Input<AmlFilesystemArchiveResponseStatus> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filesystemPath': filesystemPath,
      'status':
          pulumi.Input.mapInputValue<
            AmlFilesystemArchiveResponseStatus,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filesystemPath: pulumi.decodeInput(
        map['filesystemPath'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        AmlFilesystemArchiveResponseStatus.fromMap,
      ),
    );
  }
}
