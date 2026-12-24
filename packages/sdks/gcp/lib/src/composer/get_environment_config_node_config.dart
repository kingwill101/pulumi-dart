// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_environment_config_node_config_ip_allocation_policy.dart';
import 'get_environment_config_node_config_traffic_routing_config.dart';

class const GetEnvironmentConfigNodeConfig({
  /// IPv4 cidr range that will be used by Composer internal components.
  required final pulumi.Input<String> composerInternalIpv4CidrBlock,

  /// PSC (Private Service Connect) Network entry point. Customers can pre-create the Network Attachment and point Cloud Composer environment to use. It is possible to share network attachment among many environments, provided enough IP addresses are available.
  required final pulumi.Input<String> composerNetworkAttachment,

  /// The disk size in GB used for node VMs. Minimum size is 20GB. If unspecified, defaults to 100GB. Cannot be updated. This field is supported for Cloud Composer environments in versions composer-1.*.*-airflow-*.*.*.
  required final pulumi.Input<int> diskSizeGb,

  /// Deploys 'ip-masq-agent' daemon set in the GKE cluster and defines nonMasqueradeCIDRs equals to pod IP range so IP masquerading is used for all destination addresses, except between pods traffic. See: https://cloud.google.com/kubernetes-engine/docs/how-to/ip-masquerade-agent
  required final pulumi.Input<bool> enableIpMasqAgent,

  /// Configuration for controlling how IPs are allocated in the GKE cluster. Cannot be updated.
  required final pulumi.Input<
    List<GetEnvironmentConfigNodeConfigIpAllocationPolicy>
  >
  ipAllocationPolicies,

  /// The Compute Engine machine type used for cluster instances, specified as a name or relative resource name. For example: "projects/{project}/zones/{zone}/machineTypes/{machineType}". Must belong to the enclosing environment's project and region/zone. This field is supported for Cloud Composer environments in versions composer-1.*.*-airflow-*.*.*.
  required final pulumi.Input<String> machineType,

  /// The maximum pods per node in the GKE cluster allocated during environment creation. Lowering this value reduces IP address consumption by the Cloud Composer Kubernetes cluster. This value can only be set during environment creation, and only if the environment is VPC-Native. The range of possible values is 8-110, and the default is 32. Cannot be updated. This field is supported for Cloud Composer environments in versions composer-1.*.*-airflow-*.*.*.
  required final pulumi.Input<int> maxPodsPerNode,

  /// The Compute Engine machine type used for cluster instances, specified as a name or relative resource name. For example: "projects/{project}/zones/{zone}/machineTypes/{machineType}". Must belong to the enclosing environment's project and region/zone. The network must belong to the environment's project. If unspecified, the "default" network ID in the environment's project is used. If a Custom Subnet Network is provided, subnetwork must also be provided.
  required final pulumi.Input<String> network,

  /// The set of Google API scopes to be made available on all node VMs. Cannot be updated. If empty, defaults to ["https://www.googleapis.com/auth/cloud-platform"]. This field is supported for Cloud Composer environments in versions composer-1.*.*-airflow-*.*.*.
  required final pulumi.Input<List<String>> oauthScopes,

  /// The Google Cloud Platform Service Account to be used by the node VMs. If a service account is not specified, the "default" Compute Engine service account is used. Cannot be updated. If given, note that the service account must have roles/composer.worker for any GCP resources created under the Cloud Composer Environment.
  required final pulumi.Input<String> serviceAccount,

  /// The Compute Engine subnetwork to be used for machine communications, specified as a self-link, relative resource name (e.g. "projects/{project}/regions/{region}/subnetworks/{subnetwork}"), or by name. If subnetwork is provided, network must also be provided and the subnetwork must belong to the enclosing environment's project and region.
  required final pulumi.Input<String> subnetwork,

  /// The list of instance tags applied to all node VMs. Tags are used to identify valid sources or targets for network firewalls. Each tag within the list must comply with RFC1035. Cannot be updated.
  required final pulumi.Input<List<String>> tags,

  /// Traffic routing configuration for Cloud Composer environment.
  required final pulumi.Input<
    List<GetEnvironmentConfigNodeConfigTrafficRoutingConfig>
  >
  trafficRoutingConfigs,

  /// The Compute Engine zone in which to deploy the VMs running the Apache Airflow software, specified as the zone name or relative resource name (e.g. "projects/{project}/zones/{zone}"). Must belong to the enclosing environment's project and region. This field is supported for Cloud Composer environments in versions composer-1.*.*-airflow-*.*.*.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'composerInternalIpv4CidrBlock': composerInternalIpv4CidrBlock,
      'composerNetworkAttachment': composerNetworkAttachment,
      'diskSizeGb': diskSizeGb,
      'enableIpMasqAgent': enableIpMasqAgent,
      'ipAllocationPolicies':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigNodeConfigIpAllocationPolicy>,
            List<Map<String, dynamic>>
          >(
            ipAllocationPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigNodeConfigIpAllocationPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'machineType': machineType,
      'maxPodsPerNode': maxPodsPerNode,
      'network': network,
      'oauthScopes': oauthScopes,
      'serviceAccount': serviceAccount,
      'subnetwork': subnetwork,
      'tags': tags,
      'trafficRoutingConfigs':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigNodeConfigTrafficRoutingConfig>,
            List<Map<String, dynamic>>
          >(
            trafficRoutingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigNodeConfigTrafficRoutingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      composerInternalIpv4CidrBlock: pulumi.decodeInput(
        map['composerInternalIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      composerNetworkAttachment: pulumi.decodeInput(
        map['composerNetworkAttachment'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeInt),
      enableIpMasqAgent: pulumi.decodeInput(
        map['enableIpMasqAgent'],
        pulumi.decodeBool,
      ),
      ipAllocationPolicies: pulumi.decodeInput(
        map['ipAllocationPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigNodeConfigIpAllocationPolicy.fromMap,
        ),
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      maxPodsPerNode: pulumi.decodeInput(
        map['maxPodsPerNode'],
        pulumi.decodeInt,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      oauthScopes: pulumi.decodeInput(
        map['oauthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trafficRoutingConfigs: pulumi.decodeInput(
        map['trafficRoutingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigNodeConfigTrafficRoutingConfig.fromMap,
        ),
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
