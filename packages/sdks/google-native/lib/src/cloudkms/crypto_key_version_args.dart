// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'crypto_key_version_state.dart';
import 'external_protection_level_options.dart';

/// {@template pulumi_cloudkms_v1_crypto_key_version_args_doc}
/// The set of arguments for CryptoKeyVersion.
/// {@endtemplate}
/// {@macro pulumi_cloudkms_v1_crypto_key_version_args_doc}
class const CryptoKeyVersionArgs({
  final pulumi.Input<String?>? cryptoKeyId,

  /// ExternalProtectionLevelOptions stores a group of additional fields for configuring a CryptoKeyVersion that are specific to the EXTERNAL protection level and EXTERNAL_VPC protection levels.
  final pulumi.Input<ExternalProtectionLevelOptions?>?
  externalProtectionLevelOptions,
  required final pulumi.Input<String> keyRingId,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// The current state of the CryptoKeyVersion.
  final pulumi.Input<CryptoKeyVersionState?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptoKeyId': ?cryptoKeyId,
      'externalProtectionLevelOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ExternalProtectionLevelOptions,
            Map<String, dynamic>
          >(externalProtectionLevelOptions, (value) => value.toMap()),
      'keyRingId': keyRingId,
      'location': ?location,
      'project': ?project,
      'state':
          ?pulumi.Input.mapOptionalInputValue<CryptoKeyVersionState, String>(
            state,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoKeyId: pulumi.decodeOptionalInput(
        map['cryptoKeyId'],
        pulumi.decodeString,
      ),
      externalProtectionLevelOptions: pulumi.decodeOptionalObjectInput(
        map['externalProtectionLevelOptions'],
        ExternalProtectionLevelOptions.fromMap,
      ),
      keyRingId: pulumi.decodeInput(map['keyRingId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        CryptoKeyVersionState.fromValue,
      ),
    );
  }
}
