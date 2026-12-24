// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'drm_systems.dart';
import 'mpeg_common_encryption.dart';
import 'secret_manager_source.dart';

/// Encryption settings.
class const Encryption({
  /// Configuration for AES-128 encryption.
  final pulumi.Input<Map<String, dynamic>?>? aes128,

  /// DRM system(s) to use; at least one must be specified. If a DRM system is omitted, it is considered disabled.
  required final pulumi.Input<DrmSystems> drmSystems,

  /// Identifier for this set of encryption options.
  required final pulumi.Input<String> id,

  /// Configuration for MPEG Common Encryption (MPEG-CENC).
  final pulumi.Input<MpegCommonEncryption?>? mpegCenc,

  /// Configuration for SAMPLE-AES encryption.
  final pulumi.Input<Map<String, dynamic>?>? sampleAes,

  /// Keys are stored in Google Secret Manager.
  final pulumi.Input<SecretManagerSource?>? secretManagerKeySource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aes128': ?aes128,
      'drmSystems':
          pulumi.Input.mapInputValue<DrmSystems, Map<String, dynamic>>(
            drmSystems,
            (value) => value.toMap(),
          ),
      'id': id,
      'mpegCenc':
          ?pulumi.Input.mapOptionalInputValue<
            MpegCommonEncryption,
            Map<String, dynamic>
          >(mpegCenc, (value) => value.toMap()),
      'sampleAes': ?sampleAes,
      'secretManagerKeySource':
          ?pulumi.Input.mapOptionalInputValue<
            SecretManagerSource,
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
      drmSystems: pulumi.decodeObjectInput(
        map['drmSystems'],
        DrmSystems.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      mpegCenc: pulumi.decodeOptionalObjectInput(
        map['mpegCenc'],
        MpegCommonEncryption.fromMap,
      ),
      sampleAes: pulumi.decodeOptionalInput(
        map['sampleAes'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      secretManagerKeySource: pulumi.decodeOptionalObjectInput(
        map['secretManagerKeySource'],
        SecretManagerSource.fromMap,
      ),
    );
  }
}
