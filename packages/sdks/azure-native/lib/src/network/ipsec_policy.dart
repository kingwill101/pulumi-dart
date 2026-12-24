// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An IPSec Policy configuration for a virtual network gateway connection.
class const IpsecPolicy({
  /// The DH Group used in IKE Phase 1 for initial SA.
  required final pulumi.Input<dynamic> dhGroup,

  /// The IKE encryption algorithm (IKE phase 2).
  required final pulumi.Input<dynamic> ikeEncryption,

  /// The IKE integrity algorithm (IKE phase 2).
  required final pulumi.Input<dynamic> ikeIntegrity,

  /// The IPSec encryption algorithm (IKE phase 1).
  required final pulumi.Input<dynamic> ipsecEncryption,

  /// The IPSec integrity algorithm (IKE phase 1).
  required final pulumi.Input<dynamic> ipsecIntegrity,

  /// The Pfs Group used in IKE Phase 2 for new child SA.
  required final pulumi.Input<dynamic> pfsGroup,

  /// The IPSec Security Association (also called Quick Mode or Phase 2 SA) payload size in KB for a site to site VPN tunnel.
  required final pulumi.Input<int> saDataSizeKilobytes,

  /// The IPSec Security Association (also called Quick Mode or Phase 2 SA) lifetime in seconds for a site to site VPN tunnel.
  required final pulumi.Input<int> saLifeTimeSeconds,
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
      'saLifeTimeSeconds': saLifeTimeSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhGroup: pulumi.decodeInput(map['dhGroup'], (value) => value),
      ikeEncryption: pulumi.decodeInput(map['ikeEncryption'], (value) => value),
      ikeIntegrity: pulumi.decodeInput(map['ikeIntegrity'], (value) => value),
      ipsecEncryption: pulumi.decodeInput(
        map['ipsecEncryption'],
        (value) => value,
      ),
      ipsecIntegrity: pulumi.decodeInput(
        map['ipsecIntegrity'],
        (value) => value,
      ),
      pfsGroup: pulumi.decodeInput(map['pfsGroup'], (value) => value),
      saDataSizeKilobytes: pulumi.decodeInput(
        map['saDataSizeKilobytes'],
        pulumi.decodeInt,
      ),
      saLifeTimeSeconds: pulumi.decodeInput(
        map['saLifeTimeSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
