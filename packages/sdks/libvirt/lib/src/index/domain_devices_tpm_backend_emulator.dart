// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_tpm_backend_emulator_active_pcr_banks.dart';
import 'domain_devices_tpm_backend_emulator_encryption.dart';
import 'domain_devices_tpm_backend_emulator_profile.dart';
import 'domain_devices_tpm_backend_emulator_source.dart';

class const DomainDevicesTpmBackendEmulator({
  /// Sets the active PCR (Platform Configuration Register) banks for the emulator TPM backend.
  final pulumi.Input<DomainDevicesTpmBackendEmulatorActivePcrBanks?>?
  activePcrBanks,

  /// Enables or disables debug mode for the emulator TPM backend.
  final pulumi.Input<double?>? debug,

  /// Configures encryption settings for the emulator TPM backend.
  final pulumi.Input<DomainDevicesTpmBackendEmulatorEncryption?>? encryption,

  /// Configures whether the emulator TPM keeps its state persistent across reboots.
  final pulumi.Input<String?>? persistentState,

  /// Sets the profile configuration for the emulator TPM backend.
  final pulumi.Input<DomainDevicesTpmBackendEmulatorProfile?>? profile,

  /// Configures the source settings for the emulator TPM backend.
  final pulumi.Input<DomainDevicesTpmBackendEmulatorSource?>? source,

  /// Configures the version attributes for the emulator TPM backend.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activePcrBanks':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesTpmBackendEmulatorActivePcrBanks,
            Map<String, dynamic>
          >(activePcrBanks, (value) => value.toMap()),
      'debug': ?debug,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesTpmBackendEmulatorEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'persistentState': ?persistentState,
      'profile':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesTpmBackendEmulatorProfile,
            Map<String, dynamic>
          >(profile, (value) => value.toMap()),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesTpmBackendEmulatorSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activePcrBanks: pulumi.decodeOptionalObjectInput(
        map['activePcrBanks'],
        DomainDevicesTpmBackendEmulatorActivePcrBanks.fromMap,
      ),
      debug: pulumi.decodeOptionalInput(map['debug'], pulumi.decodeNumber),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        DomainDevicesTpmBackendEmulatorEncryption.fromMap,
      ),
      persistentState: pulumi.decodeOptionalInput(
        map['persistentState'],
        pulumi.decodeString,
      ),
      profile: pulumi.decodeOptionalObjectInput(
        map['profile'],
        DomainDevicesTpmBackendEmulatorProfile.fromMap,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesTpmBackendEmulatorSource.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
