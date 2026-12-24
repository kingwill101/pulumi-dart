// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_ip_block_response.dart';

/// VmwareSeesawConfig represents configuration parameters for an already existing Seesaw load balancer. IMPORTANT: Please note that the Anthos On-Prem API will not generate or update Seesaw configurations it can only bind a pre-existing configuration to a new user cluster. IMPORTANT: When attempting to create a user cluster with a pre-existing Seesaw load balancer you will need to follow some preparation steps before calling the 'CreateVmwareCluster' API method. First you will need to create the user cluster's namespace via kubectl. The namespace will need to use the following naming convention : -gke-onprem-mgmt or -gke-onprem-mgmt depending on whether you used the 'VmwareCluster.local_name' to disambiguate collisions; for more context see the documentation of 'VmwareCluster.local_name'. Once the namespace is created you will need to create a secret resource via kubectl. This secret will contain copies of your Seesaw credentials. The Secret must be called 'user-cluster-creds' and contain Seesaw's SSH and Cert credentials. The credentials must be keyed with the following names: 'seesaw-ssh-private-key', 'seesaw-ssh-public-key', 'seesaw-ssh-ca-key', 'seesaw-ssh-ca-cert'.
class const VmwareSeesawConfigResponse({
  /// Enable two load balancer VMs to achieve a highly-available Seesaw load balancer.
  required final pulumi.Input<bool> enableHa,

  /// In general the following format should be used for the Seesaw group name: seesaw-for-[cluster_name].
  required final pulumi.Input<String> group,

  /// The IP Blocks to be used by the Seesaw load balancer
  required final pulumi.Input<List<VmwareIpBlockResponse>> ipBlocks,

  /// MasterIP is the IP announced by the master of Seesaw group.
  required final pulumi.Input<String> masterIp,

  /// Name to be used by Stackdriver.
  required final pulumi.Input<String> stackdriverName,

  /// Names of the VMs created for this Seesaw group.
  required final pulumi.Input<List<String>> vms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableHa': enableHa,
      'group': group,
      'ipBlocks':
          pulumi.Input.mapInputValue<
            List<VmwareIpBlockResponse>,
            List<Map<String, dynamic>>
          >(
            ipBlocks,
            (value) =>
                pulumi.Input.encodeList<
                  VmwareIpBlockResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'masterIp': masterIp,
      'stackdriverName': stackdriverName,
      'vms': vms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableHa: pulumi.decodeInput(map['enableHa'], pulumi.decodeBool),
      group: pulumi.decodeInput(map['group'], pulumi.decodeString),
      ipBlocks: pulumi.decodeInput(
        map['ipBlocks'],
        (value) =>
            pulumi.decodeObjectList(value, VmwareIpBlockResponse.fromMap),
      ),
      masterIp: pulumi.decodeInput(map['masterIp'], pulumi.decodeString),
      stackdriverName: pulumi.decodeInput(
        map['stackdriverName'],
        pulumi.decodeString,
      ),
      vms: pulumi.decodeInput(
        map['vms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
