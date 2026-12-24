// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesTpmBackendEmulatorActivePcrBanks({
  /// Configures the SHA-1 PCR bank as active for the emulator TPM settings.
  final pulumi.Input<bool?>? sha1,

  /// Configures the SHA-256 PCR bank as active for the emulator TPM settings.
  final pulumi.Input<bool?>? sha256,

  /// Configures the SHA-384 PCR bank as active for the emulator TPM settings.
  final pulumi.Input<bool?>? sha384,

  /// Configures the SHA-512 PCR bank as active for the emulator TPM settings.
  final pulumi.Input<bool?>? sha512,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sha1': ?sha1,
      'sha256': ?sha256,
      'sha384': ?sha384,
      'sha512': ?sha512,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sha1: pulumi.decodeOptionalInput(map['sha1'], pulumi.decodeBool),
      sha256: pulumi.decodeOptionalInput(map['sha256'], pulumi.decodeBool),
      sha384: pulumi.decodeOptionalInput(map['sha384'], pulumi.decodeBool),
      sha512: pulumi.decodeOptionalInput(map['sha512'], pulumi.decodeBool),
    );
  }
}
