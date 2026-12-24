// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuntimeProtectionStatusResponse({
  /// The timestamp when the malware definitions were last updated.
  required final pulumi.Input<String> definitionsLastUpdated,

  /// The version of the malware definitions.
  required final pulumi.Input<String> definitionsVersion,

  /// The timestamp of the most recently completed scan, or empty if there has never been a scan.
  required final pulumi.Input<String> scanCompletedTime,

  /// The timestamp of the most recently scheduled scan, or empty if no scan has been scheduled.
  required final pulumi.Input<String> scanScheduledTime,

  /// The timestamp of the most recently started scan, or empty if there has never been a scan.
  required final pulumi.Input<String> scanStartedTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definitionsLastUpdated': definitionsLastUpdated,
      'definitionsVersion': definitionsVersion,
      'scanCompletedTime': scanCompletedTime,
      'scanScheduledTime': scanScheduledTime,
      'scanStartedTime': scanStartedTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definitionsLastUpdated: pulumi.decodeInput(
        map['definitionsLastUpdated'],
        pulumi.decodeString,
      ),
      definitionsVersion: pulumi.decodeInput(
        map['definitionsVersion'],
        pulumi.decodeString,
      ),
      scanCompletedTime: pulumi.decodeInput(
        map['scanCompletedTime'],
        pulumi.decodeString,
      ),
      scanScheduledTime: pulumi.decodeInput(
        map['scanScheduledTime'],
        pulumi.decodeString,
      ),
      scanStartedTime: pulumi.decodeInput(
        map['scanStartedTime'],
        pulumi.decodeString,
      ),
    );
  }
}
