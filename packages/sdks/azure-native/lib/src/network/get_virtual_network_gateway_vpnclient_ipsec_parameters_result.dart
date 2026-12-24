// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVirtualNetworkGatewayVpnclientIpsecParameters.
class const GetVirtualNetworkGatewayVpnclientIpsecParametersResult({
  /// The DH Group used in IKE Phase 1 for initial SA.
  final String? dhGroup,

  /// The IKE encryption algorithm (IKE phase 2).
  final String? ikeEncryption,

  /// The IKE integrity algorithm (IKE phase 2).
  final String? ikeIntegrity,

  /// The IPSec encryption algorithm (IKE phase 1).
  final String? ipsecEncryption,

  /// The IPSec integrity algorithm (IKE phase 1).
  final String? ipsecIntegrity,

  /// The Pfs Group used in IKE Phase 2 for new child SA.
  final String? pfsGroup,

  /// The IPSec Security Association (also called Quick Mode or Phase 2 SA) payload size in KB for P2S client..
  final int? saDataSizeKilobytes,

  /// The IPSec Security Association (also called Quick Mode or Phase 2 SA) lifetime in seconds for P2S client.
  final int? saLifeTimeSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhGroup': ?dhGroup,
      'ikeEncryption': ?ikeEncryption,
      'ikeIntegrity': ?ikeIntegrity,
      'ipsecEncryption': ?ipsecEncryption,
      'ipsecIntegrity': ?ipsecIntegrity,
      'pfsGroup': ?pfsGroup,
      'saDataSizeKilobytes': ?saDataSizeKilobytes,
      'saLifeTimeSeconds': ?saLifeTimeSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhGroup: pulumi.decodeOptional(map['dhGroup'], pulumi.decodeString),
      ikeEncryption: pulumi.decodeOptional(
        map['ikeEncryption'],
        pulumi.decodeString,
      ),
      ikeIntegrity: pulumi.decodeOptional(
        map['ikeIntegrity'],
        pulumi.decodeString,
      ),
      ipsecEncryption: pulumi.decodeOptional(
        map['ipsecEncryption'],
        pulumi.decodeString,
      ),
      ipsecIntegrity: pulumi.decodeOptional(
        map['ipsecIntegrity'],
        pulumi.decodeString,
      ),
      pfsGroup: pulumi.decodeOptional(map['pfsGroup'], pulumi.decodeString),
      saDataSizeKilobytes: pulumi.decodeOptional(
        map['saDataSizeKilobytes'],
        pulumi.decodeInt,
      ),
      saLifeTimeSeconds: pulumi.decodeOptional(
        map['saLifeTimeSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
