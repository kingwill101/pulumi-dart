// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network configuration in the consumer project with which the peering has to be done.
class const NetworkConfig({
  /// Management CIDR used by VMware management appliances.
  required final pulumi.Input<String> managementCidr,

  /// Optional. The relative resource name of the VMware Engine network attached to the private cloud. Specify the name in the following form: `projects/{project}/locations/{location}/vmwareEngineNetworks/{vmware_engine_network_id}` where `{project}` can either be a project number or a project ID.
  final pulumi.Input<String?>? vmwareEngineNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementCidr': managementCidr,
      'vmwareEngineNetwork': ?vmwareEngineNetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementCidr: pulumi.decodeInput(
        map['managementCidr'],
        pulumi.decodeString,
      ),
      vmwareEngineNetwork: pulumi.decodeOptionalInput(
        map['vmwareEngineNetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
