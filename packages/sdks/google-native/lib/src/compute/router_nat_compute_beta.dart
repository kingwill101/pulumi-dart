// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_nat_auto_network_tier_compute_beta.dart';
import 'router_nat_endpoint_types_item_compute_beta.dart';
import 'router_nat_log_config_compute_beta.dart';
import 'router_nat_nat_ip_allocate_option_compute_beta.dart';
import 'router_nat_rule_compute_beta.dart';
import 'router_nat_source_subnetwork_ip_ranges_to_nat_compute_beta.dart';
import 'router_nat_subnetwork_to_nat_compute_beta.dart';
import 'router_nat_type_compute_beta.dart';

/// Represents a Nat resource. It enables the VMs within the specified subnetworks to access Internet without external IP addresses. It specifies a list of subnetworks (and the ranges within) that want to use NAT. Customers can also provide the external IPs that would be used for NAT. GCP would auto-allocate ephemeral IPs if no external IPs are provided.
class const RouterNatComputeBeta({
  /// The network tier to use when automatically reserving NAT IP addresses. Must be one of: PREMIUM, STANDARD. If not specified, then the current project-level default tier is used.
  final pulumi.Input<RouterNatAutoNetworkTierComputeBeta?>? autoNetworkTier,

  /// A list of URLs of the IP resources to be drained. These IPs must be valid static external IPs that have been assigned to the NAT. These IPs should be used for updating/patching a NAT only.
  final pulumi.Input<List<String>?>? drainNatIps,

  /// Enable Dynamic Port Allocation. If not specified, it is disabled by default. If set to true, - Dynamic Port Allocation will be enabled on this NAT config. - enableEndpointIndependentMapping cannot be set to true. - If minPorts is set, minPortsPerVm must be set to a power of two greater than or equal to 32. If minPortsPerVm is not set, a minimum of 32 ports will be allocated to a VM from this NAT config.
  final pulumi.Input<bool?>? enableDynamicPortAllocation,
  final pulumi.Input<bool?>? enableEndpointIndependentMapping,

  /// List of NAT-ted endpoint types supported by the Nat Gateway. If the list is empty, then it will be equivalent to include ENDPOINT_TYPE_VM
  final pulumi.Input<List<RouterNatEndpointTypesItemComputeBeta>?>?
  endpointTypes,

  /// Timeout (in seconds) for ICMP connections. Defaults to 30s if not set.
  final pulumi.Input<int?>? icmpIdleTimeoutSec,

  /// Configure logging on this NAT.
  final pulumi.Input<RouterNatLogConfigComputeBeta?>? logConfig,

  /// Maximum number of ports allocated to a VM from this NAT config when Dynamic Port Allocation is enabled. If Dynamic Port Allocation is not enabled, this field has no effect. If Dynamic Port Allocation is enabled, and this field is set, it must be set to a power of two greater than minPortsPerVm, or 64 if minPortsPerVm is not set. If Dynamic Port Allocation is enabled and this field is not set, a maximum of 65536 ports will be allocated to a VM from this NAT config.
  final pulumi.Input<int?>? maxPortsPerVm,

  /// Minimum number of ports allocated to a VM from this NAT config. If not set, a default number of ports is allocated to a VM. This is rounded up to the nearest power of 2. For example, if the value of this field is 50, at least 64 ports are allocated to a VM.
  final pulumi.Input<int?>? minPortsPerVm,

  /// Unique name of this Nat service. The name must be 1-63 characters long and comply with RFC1035.
  final pulumi.Input<String?>? name,

  /// Specify the NatIpAllocateOption, which can take one of the following values: - MANUAL_ONLY: Uses only Nat IP addresses provided by customers. When there are not enough specified Nat IPs, the Nat service fails for new VMs. - AUTO_ONLY: Nat IPs are allocated by Google Cloud Platform; customers can't specify any Nat IPs. When choosing AUTO_ONLY, then nat_ip should be empty.
  final pulumi.Input<RouterNatNatIpAllocateOptionComputeBeta?>?
  natIpAllocateOption,

  /// A list of URLs of the IP resources used for this Nat service. These IP addresses must be valid static external IP addresses assigned to the project.
  final pulumi.Input<List<String>?>? natIps,

  /// A list of rules associated with this NAT.
  final pulumi.Input<List<RouterNatRuleComputeBeta>?>? rules,

  /// Specify the Nat option, which can take one of the following values: - ALL_SUBNETWORKS_ALL_IP_RANGES: All of the IP ranges in every Subnetwork are allowed to Nat. - ALL_SUBNETWORKS_ALL_PRIMARY_IP_RANGES: All of the primary IP ranges in every Subnetwork are allowed to Nat. - LIST_OF_SUBNETWORKS: A list of Subnetworks are allowed to Nat (specified in the field subnetwork below) The default is SUBNETWORK_IP_RANGE_TO_NAT_OPTION_UNSPECIFIED. Note that if this field contains ALL_SUBNETWORKS_ALL_IP_RANGES then there should not be any other Router.Nat section in any Router for this network in this region.
  final pulumi.Input<RouterNatSourceSubnetworkIpRangesToNatComputeBeta?>?
  sourceSubnetworkIpRangesToNat,

  /// A list of Subnetwork resources whose traffic should be translated by NAT Gateway. It is used only when LIST_OF_SUBNETWORKS is selected for the SubnetworkIpRangeToNatOption above.
  final pulumi.Input<List<RouterNatSubnetworkToNatComputeBeta>?>? subnetworks,

  /// Timeout (in seconds) for TCP established connections. Defaults to 1200s if not set.
  final pulumi.Input<int?>? tcpEstablishedIdleTimeoutSec,

  /// Timeout (in seconds) for TCP connections that are in TIME_WAIT state. Defaults to 120s if not set.
  final pulumi.Input<int?>? tcpTimeWaitTimeoutSec,

  /// Timeout (in seconds) for TCP transitory connections. Defaults to 30s if not set.
  final pulumi.Input<int?>? tcpTransitoryIdleTimeoutSec,

  /// Indicates whether this NAT is used for public or private IP translation. If unspecified, it defaults to PUBLIC.
  final pulumi.Input<RouterNatTypeComputeBeta?>? type,

  /// Timeout (in seconds) for UDP connections. Defaults to 30s if not set.
  final pulumi.Input<int?>? udpIdleTimeoutSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoNetworkTier':
          ?pulumi.Input.mapOptionalInputValue<
            RouterNatAutoNetworkTierComputeBeta,
            String
          >(autoNetworkTier, (value) => value.wireValue),
      'drainNatIps': ?drainNatIps,
      'enableDynamicPortAllocation': ?enableDynamicPortAllocation,
      'enableEndpointIndependentMapping': ?enableEndpointIndependentMapping,
      'endpointTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterNatEndpointTypesItemComputeBeta>,
            List<String>
          >(
            endpointTypes,
            (value) =>
                pulumi.Input.encodeList<
                  RouterNatEndpointTypesItemComputeBeta,
                  String
                >(value, (value) => value.wireValue),
          ),
      'icmpIdleTimeoutSec': ?icmpIdleTimeoutSec,
      'logConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RouterNatLogConfigComputeBeta,
            Map<String, dynamic>
          >(logConfig, (value) => value.toMap()),
      'maxPortsPerVm': ?maxPortsPerVm,
      'minPortsPerVm': ?minPortsPerVm,
      'name': ?name,
      'natIpAllocateOption':
          ?pulumi.Input.mapOptionalInputValue<
            RouterNatNatIpAllocateOptionComputeBeta,
            String
          >(natIpAllocateOption, (value) => value.wireValue),
      'natIps': ?natIps,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterNatRuleComputeBeta>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  RouterNatRuleComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceSubnetworkIpRangesToNat':
          ?pulumi.Input.mapOptionalInputValue<
            RouterNatSourceSubnetworkIpRangesToNatComputeBeta,
            String
          >(sourceSubnetworkIpRangesToNat, (value) => value.wireValue),
      'subnetworks':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterNatSubnetworkToNatComputeBeta>,
            List<Map<String, dynamic>>
          >(
            subnetworks,
            (value) =>
                pulumi.Input.encodeList<
                  RouterNatSubnetworkToNatComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tcpEstablishedIdleTimeoutSec': ?tcpEstablishedIdleTimeoutSec,
      'tcpTimeWaitTimeoutSec': ?tcpTimeWaitTimeoutSec,
      'tcpTransitoryIdleTimeoutSec': ?tcpTransitoryIdleTimeoutSec,
      'type':
          ?pulumi.Input.mapOptionalInputValue<RouterNatTypeComputeBeta, String>(
            type,
            (value) => value.wireValue,
          ),
      'udpIdleTimeoutSec': ?udpIdleTimeoutSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoNetworkTier: pulumi.decodeEnumOptionalInput(
        map['autoNetworkTier'],
        RouterNatAutoNetworkTierComputeBeta.fromValue,
      ),
      drainNatIps: pulumi.decodeOptionalInput(
        map['drainNatIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableDynamicPortAllocation: pulumi.decodeOptionalInput(
        map['enableDynamicPortAllocation'],
        pulumi.decodeBool,
      ),
      enableEndpointIndependentMapping: pulumi.decodeOptionalInput(
        map['enableEndpointIndependentMapping'],
        pulumi.decodeBool,
      ),
      endpointTypes: pulumi.decodeOptionalInput(
        map['endpointTypes'],
        (value) => pulumi.decodeEnumList(
          value,
          RouterNatEndpointTypesItemComputeBeta.fromValue,
        ),
      ),
      icmpIdleTimeoutSec: pulumi.decodeOptionalInput(
        map['icmpIdleTimeoutSec'],
        pulumi.decodeInt,
      ),
      logConfig: pulumi.decodeOptionalObjectInput(
        map['logConfig'],
        RouterNatLogConfigComputeBeta.fromMap,
      ),
      maxPortsPerVm: pulumi.decodeOptionalInput(
        map['maxPortsPerVm'],
        pulumi.decodeInt,
      ),
      minPortsPerVm: pulumi.decodeOptionalInput(
        map['minPortsPerVm'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      natIpAllocateOption: pulumi.decodeEnumOptionalInput(
        map['natIpAllocateOption'],
        RouterNatNatIpAllocateOptionComputeBeta.fromValue,
      ),
      natIps: pulumi.decodeOptionalInput(
        map['natIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, RouterNatRuleComputeBeta.fromMap),
      ),
      sourceSubnetworkIpRangesToNat: pulumi.decodeEnumOptionalInput(
        map['sourceSubnetworkIpRangesToNat'],
        RouterNatSourceSubnetworkIpRangesToNatComputeBeta.fromValue,
      ),
      subnetworks: pulumi.decodeOptionalInput(
        map['subnetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          RouterNatSubnetworkToNatComputeBeta.fromMap,
        ),
      ),
      tcpEstablishedIdleTimeoutSec: pulumi.decodeOptionalInput(
        map['tcpEstablishedIdleTimeoutSec'],
        pulumi.decodeInt,
      ),
      tcpTimeWaitTimeoutSec: pulumi.decodeOptionalInput(
        map['tcpTimeWaitTimeoutSec'],
        pulumi.decodeInt,
      ),
      tcpTransitoryIdleTimeoutSec: pulumi.decodeOptionalInput(
        map['tcpTransitoryIdleTimeoutSec'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        RouterNatTypeComputeBeta.fromValue,
      ),
      udpIdleTimeoutSec: pulumi.decodeOptionalInput(
        map['udpIdleTimeoutSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
