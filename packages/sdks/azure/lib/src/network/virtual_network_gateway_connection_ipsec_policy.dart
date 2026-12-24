// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNetworkGatewayConnectionIpsecPolicy({
  /// The DH group used in IKE phase 1 for initial SA. Valid options are `DHGroup1`, `DHGroup14`, `DHGroup2`, `DHGroup2048`, `DHGroup24`, `ECP256`, `ECP384`, or `None`.
  required final pulumi.Input<String> dhGroup,

  /// The IKE encryption algorithm. Valid options are `AES128`, `AES192`, `AES256`, `DES`, `DES3`, `GCMAES128`, or `GCMAES256`.
  required final pulumi.Input<String> ikeEncryption,

  /// The IKE integrity algorithm. Valid options are `GCMAES128`, `GCMAES256`, `MD5`, `SHA1`, `SHA256`, or `SHA384`.
  required final pulumi.Input<String> ikeIntegrity,

  /// The IPSec encryption algorithm. Valid options are `AES128`, `AES192`, `AES256`, `DES`, `DES3`, `GCMAES128`, `GCMAES192`, `GCMAES256`, or `None`.
  required final pulumi.Input<String> ipsecEncryption,

  /// The IPSec integrity algorithm. Valid options are `GCMAES128`, `GCMAES192`, `GCMAES256`, `MD5`, `SHA1`, or `SHA256`.
  required final pulumi.Input<String> ipsecIntegrity,

  /// The DH group used in IKE phase 2 for new child SA.
  /// Valid options are `ECP256`, `ECP384`, `PFS1`, `PFS14`, `PFS2`, `PFS2048`, `PFS24`, `PFSMM`,
  /// or `None`.
  required final pulumi.Input<String> pfsGroup,

  /// The IPSec SA payload size in KB. Must be at least `1024` KB. Defaults to `102400000` KB.
  final pulumi.Input<int?>? saDatasize,

  /// The IPSec SA lifetime in seconds. Must be at least `300` seconds. Defaults to `27000` seconds.
  final pulumi.Input<int?>? saLifetime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhGroup': dhGroup,
      'ikeEncryption': ikeEncryption,
      'ikeIntegrity': ikeIntegrity,
      'ipsecEncryption': ipsecEncryption,
      'ipsecIntegrity': ipsecIntegrity,
      'pfsGroup': pfsGroup,
      'saDatasize': ?saDatasize,
      'saLifetime': ?saLifetime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhGroup: pulumi.decodeInput(map['dhGroup'], pulumi.decodeString),
      ikeEncryption: pulumi.decodeInput(
        map['ikeEncryption'],
        pulumi.decodeString,
      ),
      ikeIntegrity: pulumi.decodeInput(
        map['ikeIntegrity'],
        pulumi.decodeString,
      ),
      ipsecEncryption: pulumi.decodeInput(
        map['ipsecEncryption'],
        pulumi.decodeString,
      ),
      ipsecIntegrity: pulumi.decodeInput(
        map['ipsecIntegrity'],
        pulumi.decodeString,
      ),
      pfsGroup: pulumi.decodeInput(map['pfsGroup'], pulumi.decodeString),
      saDatasize: pulumi.decodeOptionalInput(
        map['saDatasize'],
        pulumi.decodeInt,
      ),
      saLifetime: pulumi.decodeOptionalInput(
        map['saLifetime'],
        pulumi.decodeInt,
      ),
    );
  }
}
