// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanAdvancedBackupSetting({
  /// Backup option for a selected resource. This option is only available for Windows VSS backup jobs. Set to `{ WindowsVSS = "enabled" }` to enable Windows VSS backup option and create a VSS Windows backup.
  required final pulumi.Input<Map<String, String>> backupOptions,

  /// Type of AWS resource to be backed up. For VSS Windows backups, the only supported resource type is Amazon EC2. Valid values: `EC2`.
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupOptions': backupOptions,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupOptions: pulumi.decodeInput(
        map['backupOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
