// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FileSystemProtection({
  /// Indicates whether replication overwrite protection is enabled. Valid values: `ENABLED` or `DISABLED`.
  final pulumi.Input<String?>? replicationOverwrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'replicationOverwrite': ?replicationOverwrite};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicationOverwrite: pulumi.decodeOptionalInput(
        map['replicationOverwrite'],
        pulumi.decodeString,
      ),
    );
  }
}
