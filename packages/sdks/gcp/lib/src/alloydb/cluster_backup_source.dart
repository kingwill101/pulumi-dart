// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterBackupSource({
  /// The name of the backup resource.
  final pulumi.Input<String?>? backupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'backupName': ?backupName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupName: pulumi.decodeOptionalInput(
        map['backupName'],
        pulumi.decodeString,
      ),
    );
  }
}
