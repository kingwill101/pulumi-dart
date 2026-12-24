// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MediaInsightsPipelineConfigurationElementAmazonTranscribeCallAnalyticsProcessorConfigurationPostCallAnalyticsSettings({
  /// Should output be redacted.
  final pulumi.Input<String?>? contentRedactionOutput,

  /// ARN of the role used by AWS Transcribe to upload your post call analysis.
  required final pulumi.Input<String> dataAccessRoleArn,

  /// ID of the KMS key used to encrypt the output.
  final pulumi.Input<String?>? outputEncryptionKmsKeyId,

  /// The Amazon S3 location where you want your Call Analytics post-call transcription output stored.
  required final pulumi.Input<String> outputLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentRedactionOutput': ?contentRedactionOutput,
      'dataAccessRoleArn': dataAccessRoleArn,
      'outputEncryptionKmsKeyId': ?outputEncryptionKmsKeyId,
      'outputLocation': outputLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentRedactionOutput: pulumi.decodeOptionalInput(
        map['contentRedactionOutput'],
        pulumi.decodeString,
      ),
      dataAccessRoleArn: pulumi.decodeInput(
        map['dataAccessRoleArn'],
        pulumi.decodeString,
      ),
      outputEncryptionKmsKeyId: pulumi.decodeOptionalInput(
        map['outputEncryptionKmsKeyId'],
        pulumi.decodeString,
      ),
      outputLocation: pulumi.decodeInput(
        map['outputLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
