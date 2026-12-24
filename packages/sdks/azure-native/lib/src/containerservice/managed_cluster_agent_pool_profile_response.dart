// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_pool_gateway_profile_response.dart';
import 'agent_pool_network_profile_response.dart';
import 'agent_pool_security_profile_response.dart';
import 'agent_pool_status_response.dart';
import 'agent_pool_upgrade_settings_response.dart';
import 'agent_pool_windows_profile_response.dart';
import 'creation_data_response.dart';
import 'gpuprofile_response.dart';
import 'kubelet_config_response.dart';
import 'linux_osconfig_response.dart';
import 'local_dnsprofile_response.dart';
import 'power_state_response.dart';
import 'virtual_machine_nodes_response.dart';
import 'virtual_machines_profile_response.dart';

/// Profile for the container service agent pool.
class const ManagedClusterAgentPoolProfileResponse({
  /// The list of Availability zones to use for nodes. This can only be specified if the AgentPoolType property is 'VirtualMachineScaleSets'.
  final pulumi.Input<List<String>?>? availabilityZones,

  /// AKS will associate the specified agent pool with the Capacity Reservation Group.
  final pulumi.Input<String?>? capacityReservationGroupID,

  /// Number of agents (VMs) to host docker containers. Allowed values must be in the range of 0 to 1000 (inclusive) for user pools and in the range of 1 to 1000 (inclusive) for system pools. The default value is 1.
  final pulumi.Input<int?>? count,

  /// CreationData to be used to specify the source Snapshot ID if the node pool will be created/upgraded using a snapshot.
  final pulumi.Input<CreationDataResponse?>? creationData,

  /// The version of Kubernetes the Agent Pool is running. If orchestratorVersion is a fully specified version &lt;major.minor.patch&gt;, this field will be exactly equal to it. If orchestratorVersion is &lt;major.minor&gt;, this field will contain the full &lt;major.minor.patch&gt; version being used.
  required final pulumi.Input<String> currentOrchestratorVersion,

  /// Unique read-only string used to implement optimistic concurrency. The eTag value will change when the resource is updated. Specify an if-match or if-none-match header with the eTag value for a subsequent request to enable optimistic concurrency per the normal eTag convention.
  required final pulumi.Input<String> eTag,

  /// Whether to enable auto-scaler
  final pulumi.Input<bool?>? enableAutoScaling,

  /// Whether to enable host based OS and data drive encryption. This is only supported on certain VM sizes and in certain Azure regions. For more information, see: https://docs.microsoft.com/azure/aks/enable-host-encryption
  final pulumi.Input<bool?>? enableEncryptionAtHost,

  /// Whether to use a FIPS-enabled OS. See [Add a FIPS-enabled node pool](https://docs.microsoft.com/azure/aks/use-multiple-node-pools#add-a-fips-enabled-node-pool-preview) for more details.
  final pulumi.Input<bool?>? enableFIPS,

  /// Whether each node is allocated its own public IP. Some scenarios may require nodes in a node pool to receive their own dedicated public IP addresses. A common scenario is for gaming workloads, where a console needs to make a direct connection to a cloud virtual machine to minimize hops. For more information see [assigning a public IP per node](https://docs.microsoft.com/azure/aks/use-multiple-node-pools#assign-a-public-ip-per-node-for-your-node-pools). The default is false.
  final pulumi.Input<bool?>? enableNodePublicIP,

  /// Whether to enable UltraSSD
  final pulumi.Input<bool?>? enableUltraSSD,

  /// Profile specific to a managed agent pool in Gateway mode. This field cannot be set if agent pool mode is not Gateway.
  final pulumi.Input<AgentPoolGatewayProfileResponse?>? gatewayProfile,

  /// GPUInstanceProfile to be used to specify GPU MIG instance profile for supported GPU VM SKU.
  final pulumi.Input<String?>? gpuInstanceProfile,

  /// GPU settings for the Agent Pool.
  final pulumi.Input<GPUProfileResponse?>? gpuProfile,

  /// The fully qualified resource ID of the Dedicated Host Group to provision virtual machines from, used only in creation scenario and not allowed to changed once set. This is of the form: /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Compute/hostGroups/{hostGroupName}. For more information see [Azure dedicated hosts](https://docs.microsoft.com/azure/virtual-machines/dedicated-hosts).
  final pulumi.Input<String?>? hostGroupID,

  /// The Kubelet configuration on the agent pool nodes.
  final pulumi.Input<KubeletConfigResponse?>? kubeletConfig,

  /// Determines the placement of emptyDir volumes, container runtime data root, and Kubelet ephemeral storage.
  final pulumi.Input<String?>? kubeletDiskType,

  /// The OS configuration of Linux agent nodes.
  final pulumi.Input<LinuxOSConfigResponse?>? linuxOSConfig,

  /// Configures the per-node local DNS, with VnetDNS and KubeDNS overrides. LocalDNS helps improve performance and reliability of DNS resolution in an AKS cluster. For more details see aka.ms/aks/localdns.
  final pulumi.Input<LocalDNSProfileResponse?>? localDNSProfile,

  /// The maximum number of nodes for auto-scaling
  final pulumi.Input<int?>? maxCount,

  /// The maximum number of pods that can run on a node.
  final pulumi.Input<int?>? maxPods,

  /// Message of the day for Linux nodes, base64-encoded. A base64-encoded string which will be written to /etc/motd after decoding. This allows customization of the message of the day for Linux nodes. It must not be specified for Windows nodes. It must be a static string (i.e., will be printed raw and not be executed as a script).
  final pulumi.Input<String?>? messageOfTheDay,

  /// The minimum number of nodes for auto-scaling
  final pulumi.Input<int?>? minCount,

  /// The mode of an agent pool. A cluster must have at least one 'System' Agent Pool at all times. For additional information on agent pool restrictions and best practices, see: https://docs.microsoft.com/azure/aks/use-system-pools
  final pulumi.Input<String?>? mode,

  /// Unique name of the agent pool profile in the context of the subscription and resource group. Windows agent pool names must be 6 characters or less.
  required final pulumi.Input<String> name,

  /// Network-related settings of an agent pool.
  final pulumi.Input<AgentPoolNetworkProfileResponse?>? networkProfile,

  /// The version of node image
  required final pulumi.Input<String> nodeImageVersion,

  /// The node labels to be persisted across all nodes in agent pool.
  final pulumi.Input<Map<String, String>?>? nodeLabels,

  /// The public IP prefix ID which VM nodes should use IPs from. This is of the form: /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Network/publicIPPrefixes/{publicIPPrefixName}
  final pulumi.Input<String?>? nodePublicIPPrefixID,

  /// The taints added to new nodes during node pool create and scale. For example, key=value:NoSchedule.
  final pulumi.Input<List<String>?>? nodeTaints,

  /// The version of Kubernetes specified by the user. Both patch version &lt;major.minor.patch&gt; (e.g. 1.20.13) and &lt;major.minor&gt; (e.g. 1.20) are supported. When &lt;major.minor&gt; is specified, the latest supported GA patch version is chosen automatically. Updating the cluster with the same &lt;major.minor&gt; once it has been created (e.g. 1.14.x -&gt; 1.14) will not trigger an upgrade, even if a newer patch version is available. As a best practice, you should upgrade all node pools in an AKS cluster to the same Kubernetes version. The node pool version must have the same major version as the control plane. The node pool minor version must be within two minor versions of the control plane version. The node pool version cannot be greater than the control plane version. For more information see [upgrading a node pool](https://docs.microsoft.com/azure/aks/use-multiple-node-pools#upgrade-a-node-pool).
  final pulumi.Input<String?>? orchestratorVersion,

  /// OS Disk Size in GB to be used to specify the disk size for every machine in the master/agent pool. If you specify 0, it will apply the default osDisk size according to the vmSize specified.
  final pulumi.Input<int?>? osDiskSizeGB,

  /// The OS disk type to be used for machines in the agent pool. The default is 'Ephemeral' if the VM supports it and has a cache disk larger than the requested OSDiskSizeGB. Otherwise, defaults to 'Managed'. May not be changed after creation. For more information see [Ephemeral OS](https://docs.microsoft.com/azure/aks/cluster-configuration#ephemeral-os).
  final pulumi.Input<String?>? osDiskType,

  /// Specifies the OS SKU used by the agent pool. The default is Ubuntu if OSType is Linux. The default is Windows2019 when Kubernetes &lt;= 1.24 or Windows2022 when Kubernetes &gt;= 1.25 if OSType is Windows.
  final pulumi.Input<String?>? osSKU,

  /// The operating system type. The default is Linux.
  final pulumi.Input<String?>? osType,

  /// Pod IP Allocation Mode. The IP allocation mode for pods in the agent pool. Must be used with podSubnetId. The default is 'DynamicIndividual'.
  final pulumi.Input<String?>? podIPAllocationMode,

  /// The ID of the subnet which pods will join when launched. If omitted, pod IPs are statically assigned on the node subnet (see vnetSubnetID for more details). This is of the form: /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Network/virtualNetworks/{virtualNetworkName}/subnets/{subnetName}
  final pulumi.Input<String?>? podSubnetID,

  /// Whether the Agent Pool is running or stopped. When an Agent Pool is first created it is initially Running. The Agent Pool can be stopped by setting this field to Stopped. A stopped Agent Pool stops all of its VMs and does not accrue billing charges. An Agent Pool can only be stopped if it is Running and provisioning state is Succeeded
  final pulumi.Input<PowerStateResponse?>? powerState,

  /// The current deployment or provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// The ID for Proximity Placement Group.
  final pulumi.Input<String?>? proximityPlacementGroupID,

  /// The scale down mode to use when scaling the Agent Pool. This also effects the cluster autoscaler behavior. If not specified, it defaults to Delete.
  final pulumi.Input<String?>? scaleDownMode,

  /// The Virtual Machine Scale Set eviction policy to use. This cannot be specified unless the scaleSetPriority is 'Spot'. If not specified, the default is 'Delete'.
  final pulumi.Input<String?>? scaleSetEvictionPolicy,

  /// The Virtual Machine Scale Set priority. If not specified, the default is 'Regular'.
  final pulumi.Input<String?>? scaleSetPriority,

  /// The security settings of an agent pool.
  final pulumi.Input<AgentPoolSecurityProfileResponse?>? securityProfile,

  /// The max price (in US Dollars) you are willing to pay for spot instances. Possible values are any decimal value greater than zero or -1 which indicates default price to be up-to on-demand. Possible values are any decimal value greater than zero or -1 which indicates the willingness to pay any on-demand price. For more details on spot pricing, see [spot VMs pricing](https://docs.microsoft.com/azure/virtual-machines/spot-vms#pricing)
  final pulumi.Input<double?>? spotMaxPrice,

  /// Contains read-only information about the Agent Pool.
  final pulumi.Input<AgentPoolStatusResponse?>? status,

  /// The tags to be persisted on the agent pool virtual machine scale set.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The type of Agent Pool.
  final pulumi.Input<String?>? type,

  /// Settings for upgrading the agentpool
  final pulumi.Input<AgentPoolUpgradeSettingsResponse?>? upgradeSettings,

  /// The status of nodes in a VirtualMachines agent pool.
  final pulumi.Input<List<VirtualMachineNodesResponse>?>?
  virtualMachineNodesStatus,

  /// Specifications on VirtualMachines agent pool.
  final pulumi.Input<VirtualMachinesProfileResponse?>? virtualMachinesProfile,

  /// The size of the agent pool VMs. VM size availability varies by region. If a node contains insufficient compute resources (memory, cpu, etc) pods might fail to run correctly. For more details on restricted VM sizes, see: https://docs.microsoft.com/azure/aks/quotas-skus-regions
  final pulumi.Input<String?>? vmSize,

  /// The ID of the subnet which agent pool nodes and optionally pods will join on startup. If this is not specified, a VNET and subnet will be generated and used. If no podSubnetID is specified, this applies to nodes and pods, otherwise it applies to just nodes. This is of the form: /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Network/virtualNetworks/{virtualNetworkName}/subnets/{subnetName}
  final pulumi.Input<String?>? vnetSubnetID,

  /// The Windows agent pool's specific profile.
  final pulumi.Input<AgentPoolWindowsProfileResponse?>? windowsProfile,

  /// Determines the type of workload a node can run.
  final pulumi.Input<String?>? workloadRuntime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones': ?availabilityZones,
      'capacityReservationGroupID': ?capacityReservationGroupID,
      'count': ?count,
      'creationData':
          ?pulumi.Input.mapOptionalInputValue<
            CreationDataResponse,
            Map<String, dynamic>
          >(creationData, (value) => value.toMap()),
      'currentOrchestratorVersion': currentOrchestratorVersion,
      'eTag': eTag,
      'enableAutoScaling': ?enableAutoScaling,
      'enableEncryptionAtHost': ?enableEncryptionAtHost,
      'enableFIPS': ?enableFIPS,
      'enableNodePublicIP': ?enableNodePublicIP,
      'enableUltraSSD': ?enableUltraSSD,
      'gatewayProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPoolGatewayProfileResponse,
            Map<String, dynamic>
          >(gatewayProfile, (value) => value.toMap()),
      'gpuInstanceProfile': ?gpuInstanceProfile,
      'gpuProfile':
          ?pulumi.Input.mapOptionalInputValue<
            GPUProfileResponse,
            Map<String, dynamic>
          >(gpuProfile, (value) => value.toMap()),
      'hostGroupID': ?hostGroupID,
      'kubeletConfig':
          ?pulumi.Input.mapOptionalInputValue<
            KubeletConfigResponse,
            Map<String, dynamic>
          >(kubeletConfig, (value) => value.toMap()),
      'kubeletDiskType': ?kubeletDiskType,
      'linuxOSConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxOSConfigResponse,
            Map<String, dynamic>
          >(linuxOSConfig, (value) => value.toMap()),
      'localDNSProfile':
          ?pulumi.Input.mapOptionalInputValue<
            LocalDNSProfileResponse,
            Map<String, dynamic>
          >(localDNSProfile, (value) => value.toMap()),
      'maxCount': ?maxCount,
      'maxPods': ?maxPods,
      'messageOfTheDay': ?messageOfTheDay,
      'minCount': ?minCount,
      'mode': ?mode,
      'name': name,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPoolNetworkProfileResponse,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'nodeImageVersion': nodeImageVersion,
      'nodeLabels': ?nodeLabels,
      'nodePublicIPPrefixID': ?nodePublicIPPrefixID,
      'nodeTaints': ?nodeTaints,
      'orchestratorVersion': ?orchestratorVersion,
      'osDiskSizeGB': ?osDiskSizeGB,
      'osDiskType': ?osDiskType,
      'osSKU': ?osSKU,
      'osType': ?osType,
      'podIPAllocationMode': ?podIPAllocationMode,
      'podSubnetID': ?podSubnetID,
      'powerState':
          ?pulumi.Input.mapOptionalInputValue<
            PowerStateResponse,
            Map<String, dynamic>
          >(powerState, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'proximityPlacementGroupID': ?proximityPlacementGroupID,
      'scaleDownMode': ?scaleDownMode,
      'scaleSetEvictionPolicy': ?scaleSetEvictionPolicy,
      'scaleSetPriority': ?scaleSetPriority,
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPoolSecurityProfileResponse,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'spotMaxPrice': ?spotMaxPrice,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPoolStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'tags': ?tags,
      'type': ?type,
      'upgradeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPoolUpgradeSettingsResponse,
            Map<String, dynamic>
          >(upgradeSettings, (value) => value.toMap()),
      'virtualMachineNodesStatus':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineNodesResponse>,
            List<Map<String, dynamic>>
          >(
            virtualMachineNodesStatus,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineNodesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualMachinesProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinesProfileResponse,
            Map<String, dynamic>
          >(virtualMachinesProfile, (value) => value.toMap()),
      'vmSize': ?vmSize,
      'vnetSubnetID': ?vnetSubnetID,
      'windowsProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPoolWindowsProfileResponse,
            Map<String, dynamic>
          >(windowsProfile, (value) => value.toMap()),
      'workloadRuntime': ?workloadRuntime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      capacityReservationGroupID: pulumi.decodeOptionalInput(
        map['capacityReservationGroupID'],
        pulumi.decodeString,
      ),
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      creationData: pulumi.decodeOptionalObjectInput(
        map['creationData'],
        CreationDataResponse.fromMap,
      ),
      currentOrchestratorVersion: pulumi.decodeInput(
        map['currentOrchestratorVersion'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeInput(map['eTag'], pulumi.decodeString),
      enableAutoScaling: pulumi.decodeOptionalInput(
        map['enableAutoScaling'],
        pulumi.decodeBool,
      ),
      enableEncryptionAtHost: pulumi.decodeOptionalInput(
        map['enableEncryptionAtHost'],
        pulumi.decodeBool,
      ),
      enableFIPS: pulumi.decodeOptionalInput(
        map['enableFIPS'],
        pulumi.decodeBool,
      ),
      enableNodePublicIP: pulumi.decodeOptionalInput(
        map['enableNodePublicIP'],
        pulumi.decodeBool,
      ),
      enableUltraSSD: pulumi.decodeOptionalInput(
        map['enableUltraSSD'],
        pulumi.decodeBool,
      ),
      gatewayProfile: pulumi.decodeOptionalObjectInput(
        map['gatewayProfile'],
        AgentPoolGatewayProfileResponse.fromMap,
      ),
      gpuInstanceProfile: pulumi.decodeOptionalInput(
        map['gpuInstanceProfile'],
        pulumi.decodeString,
      ),
      gpuProfile: pulumi.decodeOptionalObjectInput(
        map['gpuProfile'],
        GPUProfileResponse.fromMap,
      ),
      hostGroupID: pulumi.decodeOptionalInput(
        map['hostGroupID'],
        pulumi.decodeString,
      ),
      kubeletConfig: pulumi.decodeOptionalObjectInput(
        map['kubeletConfig'],
        KubeletConfigResponse.fromMap,
      ),
      kubeletDiskType: pulumi.decodeOptionalInput(
        map['kubeletDiskType'],
        pulumi.decodeString,
      ),
      linuxOSConfig: pulumi.decodeOptionalObjectInput(
        map['linuxOSConfig'],
        LinuxOSConfigResponse.fromMap,
      ),
      localDNSProfile: pulumi.decodeOptionalObjectInput(
        map['localDNSProfile'],
        LocalDNSProfileResponse.fromMap,
      ),
      maxCount: pulumi.decodeOptionalInput(map['maxCount'], pulumi.decodeInt),
      maxPods: pulumi.decodeOptionalInput(map['maxPods'], pulumi.decodeInt),
      messageOfTheDay: pulumi.decodeOptionalInput(
        map['messageOfTheDay'],
        pulumi.decodeString,
      ),
      minCount: pulumi.decodeOptionalInput(map['minCount'], pulumi.decodeInt),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        AgentPoolNetworkProfileResponse.fromMap,
      ),
      nodeImageVersion: pulumi.decodeInput(
        map['nodeImageVersion'],
        pulumi.decodeString,
      ),
      nodeLabels: pulumi.decodeOptionalInput(
        map['nodeLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      nodePublicIPPrefixID: pulumi.decodeOptionalInput(
        map['nodePublicIPPrefixID'],
        pulumi.decodeString,
      ),
      nodeTaints: pulumi.decodeOptionalInput(
        map['nodeTaints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      orchestratorVersion: pulumi.decodeOptionalInput(
        map['orchestratorVersion'],
        pulumi.decodeString,
      ),
      osDiskSizeGB: pulumi.decodeOptionalInput(
        map['osDiskSizeGB'],
        pulumi.decodeInt,
      ),
      osDiskType: pulumi.decodeOptionalInput(
        map['osDiskType'],
        pulumi.decodeString,
      ),
      osSKU: pulumi.decodeOptionalInput(map['osSKU'], pulumi.decodeString),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      podIPAllocationMode: pulumi.decodeOptionalInput(
        map['podIPAllocationMode'],
        pulumi.decodeString,
      ),
      podSubnetID: pulumi.decodeOptionalInput(
        map['podSubnetID'],
        pulumi.decodeString,
      ),
      powerState: pulumi.decodeOptionalObjectInput(
        map['powerState'],
        PowerStateResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      proximityPlacementGroupID: pulumi.decodeOptionalInput(
        map['proximityPlacementGroupID'],
        pulumi.decodeString,
      ),
      scaleDownMode: pulumi.decodeOptionalInput(
        map['scaleDownMode'],
        pulumi.decodeString,
      ),
      scaleSetEvictionPolicy: pulumi.decodeOptionalInput(
        map['scaleSetEvictionPolicy'],
        pulumi.decodeString,
      ),
      scaleSetPriority: pulumi.decodeOptionalInput(
        map['scaleSetPriority'],
        pulumi.decodeString,
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        AgentPoolSecurityProfileResponse.fromMap,
      ),
      spotMaxPrice: pulumi.decodeOptionalInput(
        map['spotMaxPrice'],
        pulumi.decodeNumber,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        AgentPoolStatusResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      upgradeSettings: pulumi.decodeOptionalObjectInput(
        map['upgradeSettings'],
        AgentPoolUpgradeSettingsResponse.fromMap,
      ),
      virtualMachineNodesStatus: pulumi.decodeOptionalInput(
        map['virtualMachineNodesStatus'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualMachineNodesResponse.fromMap),
      ),
      virtualMachinesProfile: pulumi.decodeOptionalObjectInput(
        map['virtualMachinesProfile'],
        VirtualMachinesProfileResponse.fromMap,
      ),
      vmSize: pulumi.decodeOptionalInput(map['vmSize'], pulumi.decodeString),
      vnetSubnetID: pulumi.decodeOptionalInput(
        map['vnetSubnetID'],
        pulumi.decodeString,
      ),
      windowsProfile: pulumi.decodeOptionalObjectInput(
        map['windowsProfile'],
        AgentPoolWindowsProfileResponse.fromMap,
      ),
      workloadRuntime: pulumi.decodeOptionalInput(
        map['workloadRuntime'],
        pulumi.decodeString,
      ),
    );
  }
}
