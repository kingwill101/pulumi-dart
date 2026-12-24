// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterBackupdrBackupSource({
  /// The name of the BackupDR backup resource.
  final pulumi.Input<String?>? backup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'backup': ?backup};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backup: pulumi.decodeOptionalInput(map['backup'], pulumi.decodeString),
    );
  }
}
