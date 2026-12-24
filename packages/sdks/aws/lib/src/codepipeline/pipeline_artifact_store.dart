// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_artifact_store_encryption_key.dart';

class const PipelineArtifactStore({
  /// Encryption key block AWS CodePipeline uses to encrypt the data in the artifact store, such as a KMS key. If you don't specify a key, AWS CodePipeline uses the default key for S3. An `encryptionKey` block is documented below.
  final pulumi.Input<PipelineArtifactStoreEncryptionKey?>? encryptionKey,

  /// The location where AWS CodePipeline stores artifacts for a pipeline; currently only `S3` is supported.
  required final pulumi.Input<String> location,

  /// The region where the artifact store is located. Required for a cross-region CodePipeline, do not provide for a single-region CodePipeline.
  final pulumi.Input<String?>? region,

  /// The type of the artifact store, such as Amazon S3
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineArtifactStoreEncryptionKey,
            Map<String, dynamic>
          >(encryptionKey, (value) => value.toMap()),
      'location': location,
      'region': ?region,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionKey: pulumi.decodeOptionalObjectInput(
        map['encryptionKey'],
        PipelineArtifactStoreEncryptionKey.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
