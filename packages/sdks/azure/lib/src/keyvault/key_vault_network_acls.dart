// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeyVaultNetworkAcls({
  /// Specifies which traffic can bypass the network rules. Possible values are `AzureServices` and `None`.
  required final pulumi.Input<String> bypass,

  /// The Default Action to use when no rules match from `ipRules` / `virtualNetworkSubnetIds`. Possible values are `Allow` and `Deny`.
  required final pulumi.Input<String> defaultAction,

  /// One or more IP Addresses, or CIDR Blocks which should be able to access the Key Vault.
  final pulumi.Input<List<String>?>? ipRules,

  /// One or more Subnet IDs which should be able to access this Key Vault.
  final pulumi.Input<List<String>?>? virtualNetworkSubnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypass': bypass,
      'defaultAction': defaultAction,
      'ipRules': ?ipRules,
      'virtualNetworkSubnetIds': ?virtualNetworkSubnetIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypass: pulumi.decodeInput(map['bypass'], pulumi.decodeString),
      defaultAction: pulumi.decodeInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualNetworkSubnetIds: pulumi.decodeOptionalInput(
        map['virtualNetworkSubnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
