// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceManagedBackupSource({
  /// Example: 'projects/{project}/locations/{location}/backupCollections/{collection}/backups/{backup}'.
  required final pulumi.Input<String> backup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'backup': backup};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(backup: pulumi.decodeInput(map['backup'], pulumi.decodeString));
  }
}
