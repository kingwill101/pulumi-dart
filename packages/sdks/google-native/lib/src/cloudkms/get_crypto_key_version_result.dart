// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'external_protection_level_options_response.dart';
import 'key_operation_attestation_response.dart';

/// Result data returned by getCryptoKeyVersion.
class const GetCryptoKeyVersionResult({
  /// The CryptoKeyVersionAlgorithm that this CryptoKeyVersion supports.
  final String? algorithm,

  /// Statement that was generated and signed by the HSM at key creation time. Use this statement to verify attributes of the key as stored on the HSM, independently of Google. Only provided for key versions with protection_level HSM.
  final KeyOperationAttestationResponse? attestation,

  /// The time at which this CryptoKeyVersion was created.
  final String? createTime,

  /// The time this CryptoKeyVersion's key material was destroyed. Only present if state is DESTROYED.
  final String? destroyEventTime,

  /// The time this CryptoKeyVersion's key material is scheduled for destruction. Only present if state is DESTROY_SCHEDULED.
  final String? destroyTime,

  /// The root cause of the most recent external destruction failure. Only present if state is EXTERNAL_DESTRUCTION_FAILED.
  final String? externalDestructionFailureReason,

  /// ExternalProtectionLevelOptions stores a group of additional fields for configuring a CryptoKeyVersion that are specific to the EXTERNAL protection level and EXTERNAL_VPC protection levels.
  final ExternalProtectionLevelOptionsResponse? externalProtectionLevelOptions,

  /// The time this CryptoKeyVersion's key material was generated.
  final String? generateTime,

  /// The root cause of the most recent generation failure. Only present if state is GENERATION_FAILED.
  final String? generationFailureReason,

  /// The root cause of the most recent import failure. Only present if state is IMPORT_FAILED.
  final String? importFailureReason,

  /// The name of the ImportJob used in the most recent import of this CryptoKeyVersion. Only present if the underlying key material was imported.
  final String? importJob,

  /// The time at which this CryptoKeyVersion's key material was most recently imported.
  final String? importTime,

  /// The resource name for this CryptoKeyVersion in the format `projects/*/locations/*/keyRings/*/cryptoKeys/*/cryptoKeyVersions/*`.
  final String? name,

  /// The ProtectionLevel describing how crypto operations are performed with this CryptoKeyVersion.
  final String? protectionLevel,

  /// Whether or not this key version is eligible for reimport, by being specified as a target in ImportCryptoKeyVersionRequest.crypto_key_version.
  final bool? reimportEligible,

  /// The current state of the CryptoKeyVersion.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': ?algorithm,
      'attestation': ?attestation?.toMap(),
      'createTime': ?createTime,
      'destroyEventTime': ?destroyEventTime,
      'destroyTime': ?destroyTime,
      'externalDestructionFailureReason': ?externalDestructionFailureReason,
      'externalProtectionLevelOptions': ?externalProtectionLevelOptions
          ?.toMap(),
      'generateTime': ?generateTime,
      'generationFailureReason': ?generationFailureReason,
      'importFailureReason': ?importFailureReason,
      'importJob': ?importJob,
      'importTime': ?importTime,
      'name': ?name,
      'protectionLevel': ?protectionLevel,
      'reimportEligible': ?reimportEligible,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeOptional(map['algorithm'], pulumi.decodeString),
      attestation: pulumi.decodeNullableObject(
        map['attestation'],
        KeyOperationAttestationResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      destroyEventTime: pulumi.decodeOptional(
        map['destroyEventTime'],
        pulumi.decodeString,
      ),
      destroyTime: pulumi.decodeOptional(
        map['destroyTime'],
        pulumi.decodeString,
      ),
      externalDestructionFailureReason: pulumi.decodeOptional(
        map['externalDestructionFailureReason'],
        pulumi.decodeString,
      ),
      externalProtectionLevelOptions: pulumi.decodeNullableObject(
        map['externalProtectionLevelOptions'],
        ExternalProtectionLevelOptionsResponse.fromMap,
      ),
      generateTime: pulumi.decodeOptional(
        map['generateTime'],
        pulumi.decodeString,
      ),
      generationFailureReason: pulumi.decodeOptional(
        map['generationFailureReason'],
        pulumi.decodeString,
      ),
      importFailureReason: pulumi.decodeOptional(
        map['importFailureReason'],
        pulumi.decodeString,
      ),
      importJob: pulumi.decodeOptional(map['importJob'], pulumi.decodeString),
      importTime: pulumi.decodeOptional(map['importTime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      protectionLevel: pulumi.decodeOptional(
        map['protectionLevel'],
        pulumi.decodeString,
      ),
      reimportEligible: pulumi.decodeOptional(
        map['reimportEligible'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
