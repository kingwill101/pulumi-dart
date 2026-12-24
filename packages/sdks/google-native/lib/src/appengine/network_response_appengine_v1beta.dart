// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Extra network settings. Only applicable in the App Engine flexible environment.
class const NetworkResponseAppengineV1beta({
  /// List of ports, or port pairs, to forward from the virtual machine to the application container. Only applicable in the App Engine flexible environment.
  required final pulumi.Input<List<String>> forwardedPorts,

  /// The IP mode for instances. Only applicable in the App Engine flexible environment.
  required final pulumi.Input<String> instanceIpMode,

  /// Tag to apply to the instance during creation. Only applicable in the App Engine flexible environment.
  required final pulumi.Input<String> instanceTag,

  /// Google Compute Engine network where the virtual machines are created. Specify the short name, not the resource path.Defaults to default.
  required final pulumi.Input<String> name,

  /// Enable session affinity. Only applicable in the App Engine flexible environment.
  required final pulumi.Input<bool> sessionAffinity,

  /// Google Cloud Platform sub-network where the virtual machines are created. Specify the short name, not the resource path.If a subnetwork name is specified, a network name will also be required unless it is for the default network. If the network that the instance is being created in is a Legacy network, then the IP address is allocated from the IPv4Range. If the network that the instance is being created in is an auto Subnet Mode Network, then only network name should be specified (not the subnetwork_name) and the IP address is created from the IPCidrRange of the subnetwork that exists in that zone for that network. If the network that the instance is being created in is a custom Subnet Mode Network, then the subnetwork_name must be specified and the IP address is created from the IPCidrRange of the subnetwork.If specified, the subnetwork must exist in the same region as the App Engine flexible environment application.
  required final pulumi.Input<String> subnetworkName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forwardedPorts': forwardedPorts,
      'instanceIpMode': instanceIpMode,
      'instanceTag': instanceTag,
      'name': name,
      'sessionAffinity': sessionAffinity,
      'subnetworkName': subnetworkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forwardedPorts: pulumi.decodeInput(
        map['forwardedPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instanceIpMode: pulumi.decodeInput(
        map['instanceIpMode'],
        pulumi.decodeString,
      ),
      instanceTag: pulumi.decodeInput(map['instanceTag'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sessionAffinity: pulumi.decodeInput(
        map['sessionAffinity'],
        pulumi.decodeBool,
      ),
      subnetworkName: pulumi.decodeInput(
        map['subnetworkName'],
        pulumi.decodeString,
      ),
    );
  }
}
