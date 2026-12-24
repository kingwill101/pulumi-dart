// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration of a virtual network to which API Management service is deployed.
class const VirtualNetworkConfigurationResponse({
  /// The full resource ID of a subnet in a virtual network to deploy the API Management service in.
  final pulumi.Input<String?>? subnetResourceId,

  /// The name of the subnet.
  required final pulumi.Input<String> subnetname,

  /// The virtual network ID. This is typically a GUID. Expect a null GUID by default.
  required final pulumi.Input<String> vnetid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subnetResourceId': ?subnetResourceId,
      'subnetname': subnetname,
      'vnetid': vnetid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnetResourceId: pulumi.decodeOptionalInput(
        map['subnetResourceId'],
        pulumi.decodeString,
      ),
      subnetname: pulumi.decodeInput(map['subnetname'], pulumi.decodeString),
      vnetid: pulumi.decodeInput(map['vnetid'], pulumi.decodeString),
    );
  }
}
