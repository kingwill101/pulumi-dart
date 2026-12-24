// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_config_encryption_drm_systems.dart';
import 'job_template_config_encryption_mpeg_cenc.dart';
import 'job_template_config_encryption_secret_manager_key_source.dart';

class const JobTemplateConfigEncryption({
  /// Configuration for AES-128 encryption.
  final pulumi.Input<Map<String, dynamic>?>? aes128,

  /// DRM system(s) to use; at least one must be specified. If a DRM system is omitted, it is considered disabled.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateConfigEncryptionDrmSystems?>? drmSystems,

  /// Identifier for this set of encryption options.
  required final pulumi.Input<String> id,

  /// Configuration for MPEG Common Encryption (MPEG-CENC).
  /// Structure is documented below.
  final pulumi.Input<JobTemplateConfigEncryptionMpegCenc?>? mpegCenc,

  /// Configuration for SAMPLE-AES encryption.
  final pulumi.Input<Map<String, dynamic>?>? sampleAes,

  /// Configuration for secrets stored in Google Secret Manager.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateConfigEncryptionSecretManagerKeySource?>?
  secretManagerKeySource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aes128': ?aes128,
      'drmSystems':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateConfigEncryptionDrmSystems,
            Map<String, dynamic>
          >(drmSystems, (value) => value.toMap()),
      'id': id,
      'mpegCenc':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateConfigEncryptionMpegCenc,
            Map<String, dynamic>
          >(mpegCenc, (value) => value.toMap()),
      'sampleAes': ?sampleAes,
      'secretManagerKeySource':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateConfigEncryptionSecretManagerKeySource,
            Map<String, dynamic>
          >(secretManagerKeySource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aes128: pulumi.decodeOptionalInput(
        map['aes128'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      drmSystems: pulumi.decodeOptionalObjectInput(
        map['drmSystems'],
        JobTemplateConfigEncryptionDrmSystems.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      mpegCenc: pulumi.decodeOptionalObjectInput(
        map['mpegCenc'],
        JobTemplateConfigEncryptionMpegCenc.fromMap,
      ),
      sampleAes: pulumi.decodeOptionalInput(
        map['sampleAes'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      secretManagerKeySource: pulumi.decodeOptionalObjectInput(
        map['secretManagerKeySource'],
        JobTemplateConfigEncryptionSecretManagerKeySource.fromMap,
      ),
    );
  }
}
