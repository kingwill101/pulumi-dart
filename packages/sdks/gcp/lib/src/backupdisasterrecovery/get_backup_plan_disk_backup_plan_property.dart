// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBackupPlanDiskBackupPlanProperty({
  /// Indicates whether to perform a guest flush operation before taking a disk
  /// backup. When set to true, the system will attempt to ensure
  /// application-consistent backups. When set to false, the system will
  /// create crash-consistent backups.
  required final pulumi.Input<bool> guestFlush,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'guestFlush': guestFlush};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guestFlush: pulumi.decodeInput(map['guestFlush'], pulumi.decodeBool),
    );
  }
}
