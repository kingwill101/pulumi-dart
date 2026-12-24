// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_continuous_backup_info_encryption_info.dart';

class const GetClusterContinuousBackupInfo({
  /// The earliest restorable time that can be restored to. Output only field.
  required final pulumi.Input<String> earliestRestorableTime,

  /// When ContinuousBackup was most recently enabled. Set to null if ContinuousBackup is not enabled.
  required final pulumi.Input<String> enabledTime,

  /// Output only. The encryption information for the WALs and backups required for ContinuousBackup.
  required final pulumi.Input<
    List<GetClusterContinuousBackupInfoEncryptionInfo>
  >
  encryptionInfos,

  /// Days of the week on which a continuous backup is taken. Output only field. Ignored if passed into the request.
  required final pulumi.Input<List<String>> schedules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'earliestRestorableTime': earliestRestorableTime,
      'enabledTime': enabledTime,
      'encryptionInfos':
          pulumi.Input.mapInputValue<
            List<GetClusterContinuousBackupInfoEncryptionInfo>,
            List<Map<String, dynamic>>
          >(
            encryptionInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterContinuousBackupInfoEncryptionInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schedules': schedules,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      earliestRestorableTime: pulumi.decodeInput(
        map['earliestRestorableTime'],
        pulumi.decodeString,
      ),
      enabledTime: pulumi.decodeInput(map['enabledTime'], pulumi.decodeString),
      encryptionInfos: pulumi.decodeInput(
        map['encryptionInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterContinuousBackupInfoEncryptionInfo.fromMap,
        ),
      ),
      schedules: pulumi.decodeInput(
        map['schedules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
