// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VPNTunnelCipherSuitePhase1({
  /// Diffie-Hellman groups.
  final pulumi.Input<List<String>?>? dhs,

  /// Encryption algorithms.
  final pulumi.Input<List<String>?>? encryptions,

  /// Integrity algorithms.
  final pulumi.Input<List<String>?>? integrities,

  /// Pseudo-random functions.
  final pulumi.Input<List<String>?>? prves,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhs': ?dhs,
      'encryptions': ?encryptions,
      'integrities': ?integrities,
      'prves': ?prves,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhs: pulumi.decodeOptionalInput(
        map['dhs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      encryptions: pulumi.decodeOptionalInput(
        map['encryptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      integrities: pulumi.decodeOptionalInput(
        map['integrities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prves: pulumi.decodeOptionalInput(
        map['prves'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
