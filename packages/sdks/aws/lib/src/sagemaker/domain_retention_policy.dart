// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainRetentionPolicy({
  /// The retention policy for data stored on an Amazon Elastic File System (EFS) volume. Valid values are `Retain` or `Delete`.  Default value is `Retain`.
  final pulumi.Input<String?>? homeEfsFileSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'homeEfsFileSystem': ?homeEfsFileSystem};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      homeEfsFileSystem: pulumi.decodeOptionalInput(
        map['homeEfsFileSystem'],
        pulumi.decodeString,
      ),
    );
  }
}
