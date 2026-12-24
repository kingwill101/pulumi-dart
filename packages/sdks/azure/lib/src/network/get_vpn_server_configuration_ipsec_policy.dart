// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVpnServerConfigurationIpsecPolicy({
  /// The DH Group, used in IKE Phase 1.
  required final pulumi.Input<String> dhGroup,

  /// The IKE encryption algorithm, used for IKE Phase 2.
  required final pulumi.Input<String> ikeEncryption,

  /// The IKE encryption integrity algorithm, used for IKE Phase 2.
  required final pulumi.Input<String> ikeIntegrity,

  /// The IPSec encryption algorithm, used for IKE phase 1.
  required final pulumi.Input<String> ipsecEncryption,

  /// The IPSec integrity algorithm, used for IKE phase 1.
  required final pulumi.Input<String> ipsecIntegrity,

  /// The Pfs Group, used in IKE Phase 2.
  required final pulumi.Input<String> pfsGroup,

  /// The IPSec Security Association payload size in KB for a Site-to-Site VPN tunnel.
  required final pulumi.Input<int> saDataSizeKilobytes,

  /// The IPSec Security Association lifetime in seconds for a Site-to-Site VPN tunnel.
  required final pulumi.Input<int> saLifetimeSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhGroup': dhGroup,
      'ikeEncryption': ikeEncryption,
      'ikeIntegrity': ikeIntegrity,
      'ipsecEncryption': ipsecEncryption,
      'ipsecIntegrity': ipsecIntegrity,
      'pfsGroup': pfsGroup,
      'saDataSizeKilobytes': saDataSizeKilobytes,
      'saLifetimeSeconds': saLifetimeSeconds,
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
      saDataSizeKilobytes: pulumi.decodeInput(
        map['saDataSizeKilobytes'],
        pulumi.decodeInt,
      ),
      saLifetimeSeconds: pulumi.decodeInput(
        map['saLifetimeSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
