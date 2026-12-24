// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NextGenerationFirewallVirtualNetworkPanoramaPanorama({
  /// The Device Group Name to which this Firewall Resource is registered.
  final pulumi.Input<String?>? deviceGroupName,

  /// The Host Name of this Firewall Resource.
  final pulumi.Input<String?>? hostName,

  /// The name which should be used for this Palo Alto Next Generation Firewall Virtual Network Panorama. Changing this forces a new Palo Alto Next Generation Firewall Virtual Network Panorama to be created.
  final pulumi.Input<String?>? name,

  /// The name of the First Panorana server.
  final pulumi.Input<String?>? panoramaServer1,

  /// The name of the Second Panorana server.
  final pulumi.Input<String?>? panoramaServer2,

  /// The name of the Panorama Template applied to this Firewall Resource.
  final pulumi.Input<String?>? templateName,

  /// The SSH Key to connect to the Firewall Resource.
  final pulumi.Input<String?>? virtualMachineSshKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceGroupName': ?deviceGroupName,
      'hostName': ?hostName,
      'name': ?name,
      'panoramaServer1': ?panoramaServer1,
      'panoramaServer2': ?panoramaServer2,
      'templateName': ?templateName,
      'virtualMachineSshKey': ?virtualMachineSshKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceGroupName: pulumi.decodeOptionalInput(
        map['deviceGroupName'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      panoramaServer1: pulumi.decodeOptionalInput(
        map['panoramaServer1'],
        pulumi.decodeString,
      ),
      panoramaServer2: pulumi.decodeOptionalInput(
        map['panoramaServer2'],
        pulumi.decodeString,
      ),
      templateName: pulumi.decodeOptionalInput(
        map['templateName'],
        pulumi.decodeString,
      ),
      virtualMachineSshKey: pulumi.decodeOptionalInput(
        map['virtualMachineSshKey'],
        pulumi.decodeString,
      ),
    );
  }
}
