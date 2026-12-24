// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkgroupConfigurationMonitoringConfigurationS3LoggingConfiguration({
  /// Boolean whether Amazon S3 logging is enabled for the workgroup.
  required final pulumi.Input<bool> enabled,

  /// KMS key ARN to encrypt the logs published to the given Amazon S3 destination.
  final pulumi.Input<String?>? kmsKey,

  /// Amazon S3 destination URI (`s3://bucket/prefix`) for log publishing.
  final pulumi.Input<String?>? logLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'kmsKey': ?kmsKey,
      'logLocation': ?logLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
      logLocation: pulumi.decodeOptionalInput(
        map['logLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
