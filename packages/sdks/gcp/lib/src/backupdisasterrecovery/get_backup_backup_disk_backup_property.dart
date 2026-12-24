// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBackupBackupDiskBackupProperty({
  /// Indicates whether the backup is application-consistent.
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
