// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceSettingsBackupConfigurationBackupRetentionSettings({
  /// Depending on the value of retention_unit, this is used to determine if a backup needs to be deleted. If retentionUnit
  /// is 'COUNT', we will retain this many backups.
  required final pulumi.Input<int> retainedBackups,

  /// The unit that 'retained_backups' represents. Defaults to `COUNT`.
  final pulumi.Input<String?>? retentionUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retainedBackups': retainedBackups,
      'retentionUnit': ?retentionUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retainedBackups: pulumi.decodeInput(
        map['retainedBackups'],
        pulumi.decodeInt,
      ),
      retentionUnit: pulumi.decodeOptionalInput(
        map['retentionUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
