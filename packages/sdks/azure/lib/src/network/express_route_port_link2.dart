// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExpressRoutePortLink2({
  /// Whether enable administration state on the Express Route Port Link? Defaults to `false`.
  final pulumi.Input<bool?>? adminEnabled,

  /// The connector type of the Express Route Port Link.
  final pulumi.Input<String?>? connectorType,

  /// The ID of this Express Route Port Link.
  final pulumi.Input<String?>? id,

  /// The interface name of the Azure router associated with the Express Route Port Link.
  final pulumi.Input<String?>? interfaceName,

  /// The ID of the Key Vault Secret that contains the Mac security CAK key for this Express Route Port Link.
  final pulumi.Input<String?>? macsecCakKeyvaultSecretId,

  /// The MACSec cipher used for this Express Route Port Link. Possible values are `GcmAes128`, `GcmAes256`, `GcmAesXpn128` and `GcmAesXpn256`. Defaults to `GcmAes128`.
  final pulumi.Input<String?>? macsecCipher,

  /// The ID of the Key Vault Secret that contains the MACSec CKN key for this Express Route Port Link.
  final pulumi.Input<String?>? macsecCknKeyvaultSecretId,

  /// Should Secure Channel Identifier on the Express Route Port Link be enabled? Defaults to `false`.
  ///
  /// &gt; **Note:** `macsecCknKeyvaultSecretId` and `macsecCakKeyvaultSecretId` should be used together with `identity`, so that the Express Route Port instance have the right permission to access the Key Vault.
  final pulumi.Input<bool?>? macsecSciEnabled,

  /// The ID that maps from the Express Route Port Link to the patch panel port.
  final pulumi.Input<String?>? patchPanelId,

  /// The ID that maps from the patch panel port to the rack.
  final pulumi.Input<String?>? rackId,

  /// The name of the Azure router associated with the Express Route Port Link.
  final pulumi.Input<String?>? routerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminEnabled': ?adminEnabled,
      'connectorType': ?connectorType,
      'id': ?id,
      'interfaceName': ?interfaceName,
      'macsecCakKeyvaultSecretId': ?macsecCakKeyvaultSecretId,
      'macsecCipher': ?macsecCipher,
      'macsecCknKeyvaultSecretId': ?macsecCknKeyvaultSecretId,
      'macsecSciEnabled': ?macsecSciEnabled,
      'patchPanelId': ?patchPanelId,
      'rackId': ?rackId,
      'routerName': ?routerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminEnabled: pulumi.decodeOptionalInput(
        map['adminEnabled'],
        pulumi.decodeBool,
      ),
      connectorType: pulumi.decodeOptionalInput(
        map['connectorType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      interfaceName: pulumi.decodeOptionalInput(
        map['interfaceName'],
        pulumi.decodeString,
      ),
      macsecCakKeyvaultSecretId: pulumi.decodeOptionalInput(
        map['macsecCakKeyvaultSecretId'],
        pulumi.decodeString,
      ),
      macsecCipher: pulumi.decodeOptionalInput(
        map['macsecCipher'],
        pulumi.decodeString,
      ),
      macsecCknKeyvaultSecretId: pulumi.decodeOptionalInput(
        map['macsecCknKeyvaultSecretId'],
        pulumi.decodeString,
      ),
      macsecSciEnabled: pulumi.decodeOptionalInput(
        map['macsecSciEnabled'],
        pulumi.decodeBool,
      ),
      patchPanelId: pulumi.decodeOptionalInput(
        map['patchPanelId'],
        pulumi.decodeString,
      ),
      rackId: pulumi.decodeOptionalInput(map['rackId'], pulumi.decodeString),
      routerName: pulumi.decodeOptionalInput(
        map['routerName'],
        pulumi.decodeString,
      ),
    );
  }
}
