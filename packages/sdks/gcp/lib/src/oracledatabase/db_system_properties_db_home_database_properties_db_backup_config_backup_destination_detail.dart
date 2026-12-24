// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DbSystemPropertiesDbHomeDatabasePropertiesDbBackupConfigBackupDestinationDetail({
  /// The type of the database backup destination.
  /// Possible values:
  /// NFS
  /// RECOVERY_APPLIANCE
  /// OBJECT_STORE
  /// LOCAL
  /// DBRS
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
