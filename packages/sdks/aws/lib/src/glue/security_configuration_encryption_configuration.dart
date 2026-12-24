// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_configuration_encryption_configuration_cloudwatch_encryption.dart';
import 'security_configuration_encryption_configuration_job_bookmarks_encryption.dart';
import 'security_configuration_encryption_configuration_s3_encryption.dart';

class const SecurityConfigurationEncryptionConfiguration({
  /// `cloudwatchEncryption` block as described below, which contains encryption configuration for CloudWatch.
  required final pulumi.Input<
    SecurityConfigurationEncryptionConfigurationCloudwatchEncryption
  >
  cloudwatchEncryption,

  /// `jobBookmarksEncryption` block as described below, which contains encryption configuration for job bookmarks.
  required final pulumi.Input<
    SecurityConfigurationEncryptionConfigurationJobBookmarksEncryption
  >
  jobBookmarksEncryption,

  /// `s3Encryption` block as described below, which contains encryption configuration for S3 data.
  required final pulumi.Input<
    SecurityConfigurationEncryptionConfigurationS3Encryption
  >
  s3Encryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchEncryption':
          pulumi.Input.mapInputValue<
            SecurityConfigurationEncryptionConfigurationCloudwatchEncryption,
            Map<String, dynamic>
          >(cloudwatchEncryption, (value) => value.toMap()),
      'jobBookmarksEncryption':
          pulumi.Input.mapInputValue<
            SecurityConfigurationEncryptionConfigurationJobBookmarksEncryption,
            Map<String, dynamic>
          >(jobBookmarksEncryption, (value) => value.toMap()),
      's3Encryption':
          pulumi.Input.mapInputValue<
            SecurityConfigurationEncryptionConfigurationS3Encryption,
            Map<String, dynamic>
          >(s3Encryption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchEncryption: pulumi.decodeObjectInput(
        map['cloudwatchEncryption'],
        SecurityConfigurationEncryptionConfigurationCloudwatchEncryption
            .fromMap,
      ),
      jobBookmarksEncryption: pulumi.decodeObjectInput(
        map['jobBookmarksEncryption'],
        SecurityConfigurationEncryptionConfigurationJobBookmarksEncryption
            .fromMap,
      ),
      s3Encryption: pulumi.decodeObjectInput(
        map['s3Encryption'],
        SecurityConfigurationEncryptionConfigurationS3Encryption.fromMap,
      ),
    );
  }
}
