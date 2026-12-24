// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_info_response_alloydb_v1alpha.dart';

/// ContinuousBackupInfo describes the continuous backup properties of a cluster.
class const ContinuousBackupInfoResponseAlloydbV1alpha({
  /// The earliest restorable time that can be restored to. Output only field.
  required final pulumi.Input<String> earliestRestorableTime,

  /// When ContinuousBackup was most recently enabled. Set to null if ContinuousBackup is not enabled.
  required final pulumi.Input<String> enabledTime,

  /// The encryption information for the WALs and backups required for ContinuousBackup.
  required final pulumi.Input<EncryptionInfoResponseAlloydbV1alpha>
  encryptionInfo,

  /// Days of the week on which a continuous backup is taken. Output only field. Ignored if passed into the request.
  required final pulumi.Input<List<String>> schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'earliestRestorableTime': earliestRestorableTime,
      'enabledTime': enabledTime,
      'encryptionInfo':
          pulumi.Input.mapInputValue<
            EncryptionInfoResponseAlloydbV1alpha,
            Map<String, dynamic>
          >(encryptionInfo, (value) => value.toMap()),
      'schedule': schedule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      earliestRestorableTime: pulumi.decodeInput(
        map['earliestRestorableTime'],
        pulumi.decodeString,
      ),
      enabledTime: pulumi.decodeInput(map['enabledTime'], pulumi.decodeString),
      encryptionInfo: pulumi.decodeObjectInput(
        map['encryptionInfo'],
        EncryptionInfoResponseAlloydbV1alpha.fromMap,
      ),
      schedule: pulumi.decodeInput(
        map['schedule'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
