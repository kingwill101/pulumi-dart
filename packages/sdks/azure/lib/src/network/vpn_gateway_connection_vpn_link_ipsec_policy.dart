// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpnGatewayConnectionVpnLinkIpsecPolicy({
  /// The DH Group used in IKE Phase 1 for initial SA. Possible values are `None`, `DHGroup1`, `DHGroup2`, `DHGroup14`, `DHGroup24`, `DHGroup2048`, `ECP256`, `ECP384`.
  required final pulumi.Input<String> dhGroup,

  /// The IPSec encryption algorithm (IKE phase 1). Possible values are `AES128`, `AES192`, `AES256`, `DES`, `DES3`, `GCMAES128`, `GCMAES192`, `GCMAES256`, `None`.
  required final pulumi.Input<String> encryptionAlgorithm,

  /// The IKE encryption algorithm (IKE phase 2). Possible values are `DES`, `DES3`, `AES128`, `AES192`, `AES256`, `GCMAES128`, `GCMAES256`.
  required final pulumi.Input<String> ikeEncryptionAlgorithm,

  /// The IKE integrity algorithm (IKE phase 2). Possible values are `MD5`, `SHA1`, `SHA256`, `SHA384`, `GCMAES128`, `GCMAES256`.
  required final pulumi.Input<String> ikeIntegrityAlgorithm,

  /// The IPSec integrity algorithm (IKE phase 1). Possible values are `MD5`, `SHA1`, `SHA256`, `GCMAES128`, `GCMAES192`, `GCMAES256`.
  required final pulumi.Input<String> integrityAlgorithm,

  /// The Pfs Group used in IKE Phase 2 for the new child SA. Possible values are `None`, `PFS1`, `PFS2`, `PFS14`, `PFS24`, `PFS2048`, `PFSMM`, `ECP256`, `ECP384`.
  required final pulumi.Input<String> pfsGroup,

  /// The IPSec Security Association (also called Quick Mode or Phase 2 SA) payload size in KB for the site to site VPN tunnel.
  required final pulumi.Input<int> saDataSizeKb,

  /// The IPSec Security Association (also called Quick Mode or Phase 2 SA) lifetime in seconds for the site to site VPN tunnel.
  required final pulumi.Input<int> saLifetimeSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhGroup': dhGroup,
      'encryptionAlgorithm': encryptionAlgorithm,
      'ikeEncryptionAlgorithm': ikeEncryptionAlgorithm,
      'ikeIntegrityAlgorithm': ikeIntegrityAlgorithm,
      'integrityAlgorithm': integrityAlgorithm,
      'pfsGroup': pfsGroup,
      'saDataSizeKb': saDataSizeKb,
      'saLifetimeSec': saLifetimeSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhGroup: pulumi.decodeInput(map['dhGroup'], pulumi.decodeString),
      encryptionAlgorithm: pulumi.decodeInput(
        map['encryptionAlgorithm'],
        pulumi.decodeString,
      ),
      ikeEncryptionAlgorithm: pulumi.decodeInput(
        map['ikeEncryptionAlgorithm'],
        pulumi.decodeString,
      ),
      ikeIntegrityAlgorithm: pulumi.decodeInput(
        map['ikeIntegrityAlgorithm'],
        pulumi.decodeString,
      ),
      integrityAlgorithm: pulumi.decodeInput(
        map['integrityAlgorithm'],
        pulumi.decodeString,
      ),
      pfsGroup: pulumi.decodeInput(map['pfsGroup'], pulumi.decodeString),
      saDataSizeKb: pulumi.decodeInput(map['saDataSizeKb'], pulumi.decodeInt),
      saLifetimeSec: pulumi.decodeInput(map['saLifetimeSec'], pulumi.decodeInt),
    );
  }
}
