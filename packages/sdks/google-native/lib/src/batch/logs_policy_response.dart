// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// LogsPolicy describes how outputs from a Job's Tasks (stdout/stderr) will be preserved.
class const LogsPolicyResponse({
  /// Optional. Additional settings for Cloud Logging. It will only take effect when the destination of LogsPolicy is set to CLOUD_LOGGING.
  required final pulumi.Input<Map<String, dynamic>> cloudLoggingOption,

  /// Where logs should be saved.
  required final pulumi.Input<String> destination,

  /// The path to which logs are saved when the destination = PATH. This can be a local file path on the VM, or under the mount point of a Persistent Disk or Filestore, or a Cloud Storage path.
  required final pulumi.Input<String> logsPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudLoggingOption': cloudLoggingOption,
      'destination': destination,
      'logsPath': logsPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudLoggingOption: pulumi.decodeInput(
        map['cloudLoggingOption'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      logsPath: pulumi.decodeInput(map['logsPath'], pulumi.decodeString),
    );
  }
}
