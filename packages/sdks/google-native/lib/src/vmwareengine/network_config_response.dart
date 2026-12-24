// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network configuration in the consumer project with which the peering has to be done.
class const NetworkConfigResponse({
  /// DNS Server IP of the Private Cloud. All DNS queries can be forwarded to this address for name resolution of Private Cloud's management entities like vCenter, NSX-T Manager and ESXi hosts.
  required final pulumi.Input<String> dnsServerIp,

  /// Management CIDR used by VMware management appliances.
  required final pulumi.Input<String> managementCidr,

  /// The IP address layout version of the management IP address range. Possible versions include: * `managementIpAddressLayoutVersion=1`: Indicates the legacy IP address layout used by some existing private clouds. This is no longer supported for new private clouds as it does not support all features. * `managementIpAddressLayoutVersion=2`: Indicates the latest IP address layout used by all newly created private clouds. This version supports all current features.
  required final pulumi.Input<int> managementIpAddressLayoutVersion,

  /// Optional. The relative resource name of the VMware Engine network attached to the private cloud. Specify the name in the following form: `projects/{project}/locations/{location}/vmwareEngineNetworks/{vmware_engine_network_id}` where `{project}` can either be a project number or a project ID.
  required final pulumi.Input<String> vmwareEngineNetwork,

  /// The canonical name of the VMware Engine network in the form: `projects/{project_number}/locations/{location}/vmwareEngineNetworks/{vmware_engine_network_id}`
  required final pulumi.Input<String> vmwareEngineNetworkCanonical,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsServerIp': dnsServerIp,
      'managementCidr': managementCidr,
      'managementIpAddressLayoutVersion': managementIpAddressLayoutVersion,
      'vmwareEngineNetwork': vmwareEngineNetwork,
      'vmwareEngineNetworkCanonical': vmwareEngineNetworkCanonical,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServerIp: pulumi.decodeInput(map['dnsServerIp'], pulumi.decodeString),
      managementCidr: pulumi.decodeInput(
        map['managementCidr'],
        pulumi.decodeString,
      ),
      managementIpAddressLayoutVersion: pulumi.decodeInput(
        map['managementIpAddressLayoutVersion'],
        pulumi.decodeInt,
      ),
      vmwareEngineNetwork: pulumi.decodeInput(
        map['vmwareEngineNetwork'],
        pulumi.decodeString,
      ),
      vmwareEngineNetworkCanonical: pulumi.decodeInput(
        map['vmwareEngineNetworkCanonical'],
        pulumi.decodeString,
      ),
    );
  }
}
