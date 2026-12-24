// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Unencrypted credentials for accessing device.
class const UnencryptedCredentialsResponse({
  /// Name of the job.
  required final pulumi.Input<String> jobName,

  /// Secrets related to this job.
  required final pulumi.Input<dynamic> jobSecrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'jobName': jobName, 'jobSecrets': jobSecrets};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      jobSecrets: pulumi.decodeInput(map['jobSecrets'], (value) => value),
    );
  }
}
