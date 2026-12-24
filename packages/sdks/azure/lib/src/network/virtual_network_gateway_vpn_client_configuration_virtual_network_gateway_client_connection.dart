// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNetworkGatewayVpnClientConfigurationVirtualNetworkGatewayClientConnection({
  /// A list of address prefixes for P2S VPN Client.
  required final pulumi.Input<List<String>> addressPrefixes,

  /// The name of the Virtual Network Gateway Client Connection.
  required final pulumi.Input<String> name,

  /// A list of names of Virtual Network Gateway Policy Groups.
  required final pulumi.Input<List<String>> policyGroupNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': addressPrefixes,
      'name': name,
      'policyGroupNames': policyGroupNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policyGroupNames: pulumi.decodeInput(
        map['policyGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
