// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hci_deployment_setting_scale_unit_infrastructure_network_ip_pool.dart';

class const HciDeploymentSettingScaleUnitInfrastructureNetwork({
  /// Whether DHCP is enabled for hosts and cluster IPs. Possible values are `true` and `false`. defaults to `false`. Changing this forces a new Stack HCI Deployment Setting to be created.
  ///
  /// &gt; **Note:** If `dhcpEnabled` is set to `false`, the deployment will use static IPs. If set to `true`, the gateway and DNS servers are not required.
  final pulumi.Input<bool?>? dhcpEnabled,

  /// Specifies a list of IPv4 addresses of the DNS servers in your environment. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<List<String>> dnsServers,

  /// Specifies the default gateway that should be used for the provided IP address space. It should be in the format of an IPv4 IP address. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> gateway,

  /// One or more `ipPool` blocks as defined below. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<
    List<HciDeploymentSettingScaleUnitInfrastructureNetworkIpPool>
  >
  ipPools,

  /// Specifies the subnet mask that matches the provided IP address space. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> subnetMask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpEnabled': ?dhcpEnabled,
      'dnsServers': dnsServers,
      'gateway': gateway,
      'ipPools':
          pulumi.Input.mapInputValue<
            List<HciDeploymentSettingScaleUnitInfrastructureNetworkIpPool>,
            List<Map<String, dynamic>>
          >(
            ipPools,
            (value) =>
                pulumi.Input.encodeList<
                  HciDeploymentSettingScaleUnitInfrastructureNetworkIpPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnetMask': subnetMask,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhcpEnabled: pulumi.decodeOptionalInput(
        map['dhcpEnabled'],
        pulumi.decodeBool,
      ),
      dnsServers: pulumi.decodeInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gateway: pulumi.decodeInput(map['gateway'], pulumi.decodeString),
      ipPools: pulumi.decodeInput(
        map['ipPools'],
        (value) => pulumi.decodeObjectList(
          value,
          HciDeploymentSettingScaleUnitInfrastructureNetworkIpPool.fromMap,
        ),
      ),
      subnetMask: pulumi.decodeInput(map['subnetMask'], pulumi.decodeString),
    );
  }
}
