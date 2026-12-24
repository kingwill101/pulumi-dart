// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'external_protection_level_options_response.dart';
import 'key_operation_attestation_response.dart';

/// A CryptoKeyVersion represents an individual cryptographic key, and the associated key material. An ENABLED version can be used for cryptographic operations. For security reasons, the raw cryptographic key material represented by a CryptoKeyVersion can never be viewed or exported. It can only be used to encrypt, decrypt, or sign data when an authorized user or application invokes Cloud KMS.
class const CryptoKeyVersionResponse({
  /// The CryptoKeyVersionAlgorithm that this CryptoKeyVersion supports.
  required final pulumi.Input<String> algorithm,

  /// Statement that was generated and signed by the HSM at key creation time. Use this statement to verify attributes of the key as stored on the HSM, independently of Google. Only provided for key versions with protection_level HSM.
  required final pulumi.Input<KeyOperationAttestationResponse> attestation,

  /// The time at which this CryptoKeyVersion was created.
  required final pulumi.Input<String> createTime,

  /// The time this CryptoKeyVersion's key material was destroyed. Only present if state is DESTROYED.
  required final pulumi.Input<String> destroyEventTime,

  /// The time this CryptoKeyVersion's key material is scheduled for destruction. Only present if state is DESTROY_SCHEDULED.
  required final pulumi.Input<String> destroyTime,

  /// The root cause of the most recent external destruction failure. Only present if state is EXTERNAL_DESTRUCTION_FAILED.
  required final pulumi.Input<String> externalDestructionFailureReason,

  /// ExternalProtectionLevelOptions stores a group of additional fields for configuring a CryptoKeyVersion that are specific to the EXTERNAL protection level and EXTERNAL_VPC protection levels.
  required final pulumi.Input<ExternalProtectionLevelOptionsResponse>
  externalProtectionLevelOptions,

  /// The time this CryptoKeyVersion's key material was generated.
  required final pulumi.Input<String> generateTime,

  /// The root cause of the most recent generation failure. Only present if state is GENERATION_FAILED.
  required final pulumi.Input<String> generationFailureReason,

  /// The root cause of the most recent import failure. Only present if state is IMPORT_FAILED.
  required final pulumi.Input<String> importFailureReason,

  /// The name of the ImportJob used in the most recent import of this CryptoKeyVersion. Only present if the underlying key material was imported.
  required final pulumi.Input<String> importJob,

  /// The time at which this CryptoKeyVersion's key material was most recently imported.
  required final pulumi.Input<String> importTime,

  /// The resource name for this CryptoKeyVersion in the format `projects/*/locations/*/keyRings/*/cryptoKeys/*/cryptoKeyVersions/*`.
  required final pulumi.Input<String> name,

  /// The ProtectionLevel describing how crypto operations are performed with this CryptoKeyVersion.
  required final pulumi.Input<String> protectionLevel,

  /// Whether or not this key version is eligible for reimport, by being specified as a target in ImportCryptoKeyVersionRequest.crypto_key_version.
  required final pulumi.Input<bool> reimportEligible,

  /// The current state of the CryptoKeyVersion.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'attestation':
          pulumi.Input.mapInputValue<
            KeyOperationAttestationResponse,
            Map<String, dynamic>
          >(attestation, (value) => value.toMap()),
      'createTime': createTime,
      'destroyEventTime': destroyEventTime,
      'destroyTime': destroyTime,
      'externalDestructionFailureReason': externalDestructionFailureReason,
      'externalProtectionLevelOptions':
          pulumi.Input.mapInputValue<
            ExternalProtectionLevelOptionsResponse,
            Map<String, dynamic>
          >(externalProtectionLevelOptions, (value) => value.toMap()),
      'generateTime': generateTime,
      'generationFailureReason': generationFailureReason,
      'importFailureReason': importFailureReason,
      'importJob': importJob,
      'importTime': importTime,
      'name': name,
      'protectionLevel': protectionLevel,
      'reimportEligible': reimportEligible,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      attestation: pulumi.decodeObjectInput(
        map['attestation'],
        KeyOperationAttestationResponse.fromMap,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      destroyEventTime: pulumi.decodeInput(
        map['destroyEventTime'],
        pulumi.decodeString,
      ),
      destroyTime: pulumi.decodeInput(map['destroyTime'], pulumi.decodeString),
      externalDestructionFailureReason: pulumi.decodeInput(
        map['externalDestructionFailureReason'],
        pulumi.decodeString,
      ),
      externalProtectionLevelOptions: pulumi.decodeObjectInput(
        map['externalProtectionLevelOptions'],
        ExternalProtectionLevelOptionsResponse.fromMap,
      ),
      generateTime: pulumi.decodeInput(
        map['generateTime'],
        pulumi.decodeString,
      ),
      generationFailureReason: pulumi.decodeInput(
        map['generationFailureReason'],
        pulumi.decodeString,
      ),
      importFailureReason: pulumi.decodeInput(
        map['importFailureReason'],
        pulumi.decodeString,
      ),
      importJob: pulumi.decodeInput(map['importJob'], pulumi.decodeString),
      importTime: pulumi.decodeInput(map['importTime'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protectionLevel: pulumi.decodeInput(
        map['protectionLevel'],
        pulumi.decodeString,
      ),
      reimportEligible: pulumi.decodeInput(
        map['reimportEligible'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
