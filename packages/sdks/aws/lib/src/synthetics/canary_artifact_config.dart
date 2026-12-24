// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'canary_artifact_config_s3_encryption.dart';

class const CanaryArtifactConfig({
  /// Configuration of the encryption-at-rest settings for artifacts that the canary uploads to Amazon S3. See S3 Encryption.
  final pulumi.Input<CanaryArtifactConfigS3Encryption?>? s3Encryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Encryption':
          ?pulumi.Input.mapOptionalInputValue<
            CanaryArtifactConfigS3Encryption,
            Map<String, dynamic>
          >(s3Encryption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Encryption: pulumi.decodeOptionalObjectInput(
        map['s3Encryption'],
        CanaryArtifactConfigS3Encryption.fromMap,
      ),
    );
  }
}
