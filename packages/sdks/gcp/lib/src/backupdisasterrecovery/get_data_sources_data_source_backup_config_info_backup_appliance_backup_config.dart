// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSourcesDataSourceBackupConfigInfoBackupApplianceBackupConfig({
  /// The name of the application.
  required final pulumi.Input<String> applicationName,

  /// The ID of the backup appliance.
  required final pulumi.Input<String> backupApplianceId,

  /// The name of the backup appliance.
  required final pulumi.Input<String> backupApplianceName,

  /// The name of the host where the application is running.
  required final pulumi.Input<String> hostName,

  /// The ID of the SLA of this application.
  required final pulumi.Input<String> slaId,

  /// The name of the SLP associated with the application.
  required final pulumi.Input<String> slpName,

  /// The name of the SLT associated with the application.
  required final pulumi.Input<String> sltName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': applicationName,
      'backupApplianceId': backupApplianceId,
      'backupApplianceName': backupApplianceName,
      'hostName': hostName,
      'slaId': slaId,
      'slpName': slpName,
      'sltName': sltName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      backupApplianceId: pulumi.decodeInput(
        map['backupApplianceId'],
        pulumi.decodeString,
      ),
      backupApplianceName: pulumi.decodeInput(
        map['backupApplianceName'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      slaId: pulumi.decodeInput(map['slaId'], pulumi.decodeString),
      slpName: pulumi.decodeInput(map['slpName'], pulumi.decodeString),
      sltName: pulumi.decodeInput(map['sltName'], pulumi.decodeString),
    );
  }
}
