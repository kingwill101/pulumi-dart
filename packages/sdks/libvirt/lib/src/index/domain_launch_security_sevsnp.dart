// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainLaunchSecuritySevsnp({
  /// Configures the author key for the SEV-SNP feature in the domain.
  final pulumi.Input<String?>? authorKey,

  /// Sets the circular bit position for the SEV-SNP configuration in the domain.
  final pulumi.Input<double?>? cbitPos,

  /// Configures guest visible workarounds for SEV-SNP to enhance compatibility and performance.
  final pulumi.Input<String?>? guestVisibleWorkarounds,

  /// Sets the host-specific data for the SEV-SNP configuration.
  final pulumi.Input<String?>? hostData,

  /// Configures identifier authorization settings for SEV-SNP.
  final pulumi.Input<String?>? idAuth,

  /// Configures ID block settings for SEV-SNP in the domain.
  final pulumi.Input<String?>? idBlock,

  /// Configures kernel hashes for SEV-SNP to ensure integrity verification.
  final pulumi.Input<String?>? kernelHashes,

  /// Sets the security policy for SEV-SNP operations within the domain.
  final pulumi.Input<double?>? policy,

  /// Configures the reduced physical bits setting for SEV-SNP to assign smaller address spaces.
  final pulumi.Input<double?>? reducedPhysBits,

  /// Configures the VCEK (Virtual Machine Key) for the SEV-SNP feature.
  final pulumi.Input<String?>? vcek,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorKey': ?authorKey,
      'cbitPos': ?cbitPos,
      'guestVisibleWorkarounds': ?guestVisibleWorkarounds,
      'hostData': ?hostData,
      'idAuth': ?idAuth,
      'idBlock': ?idBlock,
      'kernelHashes': ?kernelHashes,
      'policy': ?policy,
      'reducedPhysBits': ?reducedPhysBits,
      'vcek': ?vcek,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorKey: pulumi.decodeOptionalInput(
        map['authorKey'],
        pulumi.decodeString,
      ),
      cbitPos: pulumi.decodeOptionalInput(map['cbitPos'], pulumi.decodeNumber),
      guestVisibleWorkarounds: pulumi.decodeOptionalInput(
        map['guestVisibleWorkarounds'],
        pulumi.decodeString,
      ),
      hostData: pulumi.decodeOptionalInput(
        map['hostData'],
        pulumi.decodeString,
      ),
      idAuth: pulumi.decodeOptionalInput(map['idAuth'], pulumi.decodeString),
      idBlock: pulumi.decodeOptionalInput(map['idBlock'], pulumi.decodeString),
      kernelHashes: pulumi.decodeOptionalInput(
        map['kernelHashes'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeNumber),
      reducedPhysBits: pulumi.decodeOptionalInput(
        map['reducedPhysBits'],
        pulumi.decodeNumber,
      ),
      vcek: pulumi.decodeOptionalInput(map['vcek'], pulumi.decodeString),
    );
  }
}
