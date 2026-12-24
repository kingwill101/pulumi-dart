// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'drm_systems_response.dart';
import 'mpeg_common_encryption_response.dart';
import 'secret_manager_source_response.dart';

/// Encryption settings.
class const EncryptionResponse({
  /// Configuration for AES-128 encryption.
  required final pulumi.Input<Map<String, dynamic>> aes128,

  /// DRM system(s) to use; at least one must be specified. If a DRM system is omitted, it is considered disabled.
  required final pulumi.Input<DrmSystemsResponse> drmSystems,

  /// Configuration for MPEG Common Encryption (MPEG-CENC).
  required final pulumi.Input<MpegCommonEncryptionResponse> mpegCenc,

  /// Configuration for SAMPLE-AES encryption.
  required final pulumi.Input<Map<String, dynamic>> sampleAes,

  /// Keys are stored in Google Secret Manager.
  required final pulumi.Input<SecretManagerSourceResponse>
  secretManagerKeySource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aes128': aes128,
      'drmSystems':
          pulumi.Input.mapInputValue<DrmSystemsResponse, Map<String, dynamic>>(
            drmSystems,
            (value) => value.toMap(),
          ),
      'mpegCenc':
          pulumi.Input.mapInputValue<
            MpegCommonEncryptionResponse,
            Map<String, dynamic>
          >(mpegCenc, (value) => value.toMap()),
      'sampleAes': sampleAes,
      'secretManagerKeySource':
          pulumi.Input.mapInputValue<
            SecretManagerSourceResponse,
            Map<String, dynamic>
          >(secretManagerKeySource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aes128: pulumi.decodeInput(
        map['aes128'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      drmSystems: pulumi.decodeObjectInput(
        map['drmSystems'],
        DrmSystemsResponse.fromMap,
      ),
      mpegCenc: pulumi.decodeObjectInput(
        map['mpegCenc'],
        MpegCommonEncryptionResponse.fromMap,
      ),
      sampleAes: pulumi.decodeInput(
        map['sampleAes'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      secretManagerKeySource: pulumi.decodeObjectInput(
        map['secretManagerKeySource'],
        SecretManagerSourceResponse.fromMap,
      ),
    );
  }
}
