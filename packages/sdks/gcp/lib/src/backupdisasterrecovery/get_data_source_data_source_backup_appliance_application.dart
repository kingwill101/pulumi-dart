// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSourceDataSourceBackupApplianceApplication({
  /// Appliance Id of the Backup Appliance.
  required final pulumi.Input<String> applianceId,

  /// The appid field of the application within the Backup Appliance.
  required final pulumi.Input<String> applicationId,

  /// The name of the Application as known to the Backup Appliance.
  required final pulumi.Input<String> applicationName,

  /// Appliance name.
  required final pulumi.Input<String> backupAppliance,

  /// Hostid of the application host.
  required final pulumi.Input<String> hostId,

  /// Hostname of the host where the application is running.
  required final pulumi.Input<String> hostname,

  /// The type of the application. e.g. VMBackup
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applianceId': applianceId,
      'applicationId': applicationId,
      'applicationName': applicationName,
      'backupAppliance': backupAppliance,
      'hostId': hostId,
      'hostname': hostname,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applianceId: pulumi.decodeInput(map['applianceId'], pulumi.decodeString),
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      applicationName: pulumi.decodeInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      backupAppliance: pulumi.decodeInput(
        map['backupAppliance'],
        pulumi.decodeString,
      ),
      hostId: pulumi.decodeInput(map['hostId'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
