// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRoutersRouterInterface({
  required final pulumi.Input<String> ipRange,
  required final pulumi.Input<String> linkedInterconnectAttachment,
  required final pulumi.Input<String> linkedVpnTunnel,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> privateIpAddress,
  required final pulumi.Input<String> redundantInterface,
  required final pulumi.Input<String> subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipRange': ipRange,
      'linkedInterconnectAttachment': linkedInterconnectAttachment,
      'linkedVpnTunnel': linkedVpnTunnel,
      'name': name,
      'privateIpAddress': privateIpAddress,
      'redundantInterface': redundantInterface,
      'subnetwork': subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipRange: pulumi.decodeInput(map['ipRange'], pulumi.decodeString),
      linkedInterconnectAttachment: pulumi.decodeInput(
        map['linkedInterconnectAttachment'],
        pulumi.decodeString,
      ),
      linkedVpnTunnel: pulumi.decodeInput(
        map['linkedVpnTunnel'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      redundantInterface: pulumi.decodeInput(
        map['redundantInterface'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
    );
  }
}
