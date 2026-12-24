// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A POSIX filesystem resource.
class const PosixFilesystemResponse({
  /// Root directory path to the filesystem.
  required final pulumi.Input<String> rootDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rootDirectory': rootDirectory};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rootDirectory: pulumi.decodeInput(
        map['rootDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
