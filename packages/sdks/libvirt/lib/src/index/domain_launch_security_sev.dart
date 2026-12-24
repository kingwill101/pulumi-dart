// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainLaunchSecuritySev({
  /// Sets the position of the circular bit for SEV in the domain's configuration.
  final pulumi.Input<double?>? cbitPos,

  /// Configures the Diffie-Hellman certificate parameter for SEV.
  required final pulumi.Input<String> dhCert,

  /// Configures kernel hashes for SEV to ensure integrity verification.
  final pulumi.Input<String?>? kernelHashes,

  /// Sets the security policy for SEV operations within the domain.
  final pulumi.Input<double?>? policy,

  /// Configures the reduced physical bits setting for SEV to assign smaller address spaces.
  final pulumi.Input<double?>? reducedPhysBits,

  /// Sets the SEV session identifier for managing virtual machine security.
  required final pulumi.Input<String> session,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cbitPos': ?cbitPos,
      'dhCert': dhCert,
      'kernelHashes': ?kernelHashes,
      'policy': ?policy,
      'reducedPhysBits': ?reducedPhysBits,
      'session': session,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cbitPos: pulumi.decodeOptionalInput(map['cbitPos'], pulumi.decodeNumber),
      dhCert: pulumi.decodeInput(map['dhCert'], pulumi.decodeString),
      kernelHashes: pulumi.decodeOptionalInput(
        map['kernelHashes'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeNumber),
      reducedPhysBits: pulumi.decodeOptionalInput(
        map['reducedPhysBits'],
        pulumi.decodeNumber,
      ),
      session: pulumi.decodeInput(map['session'], pulumi.decodeString),
    );
  }
}
