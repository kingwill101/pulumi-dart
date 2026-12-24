// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VPNTunnelCipherSuitePhase2({
  /// Encryption algorithms.
  final pulumi.Input<List<String>?>? encryptions,

  /// Integrity algorithms.
  final pulumi.Input<List<String>?>? integrities,

  /// Perfect forward secrecy groups.
  final pulumi.Input<List<String>?>? pfs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptions': ?encryptions,
      'integrities': ?integrities,
      'pfs': ?pfs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptions: pulumi.decodeOptionalInput(
        map['encryptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      integrities: pulumi.decodeOptionalInput(
        map['integrities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pfs: pulumi.decodeOptionalInput(
        map['pfs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
