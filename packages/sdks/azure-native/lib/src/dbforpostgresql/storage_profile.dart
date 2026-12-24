// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage Profile properties of a server
class const StorageProfile({
  /// Backup retention days for the server.
  final pulumi.Input<int?>? backupRetentionDays,

  /// Enable Geo-redundant or not for server backup.
  final pulumi.Input<dynamic>? geoRedundantBackup,

  /// Enable Storage Auto Grow.
  final pulumi.Input<dynamic>? storageAutogrow,

  /// Max storage allowed for a server.
  final pulumi.Input<int?>? storageMB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupRetentionDays': ?backupRetentionDays,
      'geoRedundantBackup': ?geoRedundantBackup,
      'storageAutogrow': ?storageAutogrow,
      'storageMB': ?storageMB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupRetentionDays: pulumi.decodeOptionalInput(
        map['backupRetentionDays'],
        pulumi.decodeInt,
      ),
      geoRedundantBackup: pulumi.decodeOptionalInput(
        map['geoRedundantBackup'],
        (value) => value,
      ),
      storageAutogrow: pulumi.decodeOptionalInput(
        map['storageAutogrow'],
        (value) => value,
      ),
      storageMB: pulumi.decodeOptionalInput(map['storageMB'], pulumi.decodeInt),
    );
  }
}
