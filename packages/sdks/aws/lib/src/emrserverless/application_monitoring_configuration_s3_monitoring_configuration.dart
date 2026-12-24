// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationMonitoringConfigurationS3MonitoringConfiguration({
  /// The KMS key ARN to encrypt the logs published to the given Amazon S3 destination.
  final pulumi.Input<String?>? encryptionKeyArn,

  /// The Amazon S3 destination URI for log publishing.
  final pulumi.Input<String?>? logUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionKeyArn': ?encryptionKeyArn,
      'logUri': ?logUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionKeyArn: pulumi.decodeOptionalInput(
        map['encryptionKeyArn'],
        pulumi.decodeString,
      ),
      logUri: pulumi.decodeOptionalInput(map['logUri'], pulumi.decodeString),
    );
  }
}
