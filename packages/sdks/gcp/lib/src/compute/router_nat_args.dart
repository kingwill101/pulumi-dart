// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_nat_log_config.dart';
import 'router_nat_nat64_subnetwork.dart';
import 'router_nat_rule.dart';
import 'router_nat_subnetwork.dart';

/// {@template pulumi_compute_router_nat_router_nat_args_doc}
/// The set of arguments for RouterNat.
/// {@endtemplate}
/// {@macro pulumi_compute_router_nat_router_nat_args_doc}
class const RouterNatArgs({
  /// The network tier to use when automatically reserving NAT IP addresses.
  /// Must be one of: PREMIUM, STANDARD. If not specified, then the current
  /// project-level default tier is used.
  /// Possible values are: `PREMIUM`, `STANDARD`.
  final pulumi.Input<String?>? autoNetworkTier,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A list of URLs of the IP resources to be drained. These IPs must be
  /// valid static external IPs that have been assigned to the NAT.
  final pulumi.Input<List<String>?>? drainNatIps,

  /// Enable Dynamic Port Allocation.
  /// If minPortsPerVm is set, minPortsPerVm must be set to a power of two greater than or equal to 32.
  /// If minPortsPerVm is not set, a minimum of 32 ports will be allocated to a VM from this NAT config.
  /// If maxPortsPerVm is set, maxPortsPerVm must be set to a power of two greater than minPortsPerVm.
  /// If maxPortsPerVm is not set, a maximum of 65536 ports will be allocated to a VM from this NAT config.
  /// Mutually exclusive with enableEndpointIndependentMapping.
  final pulumi.Input<bool?>? enableDynamicPortAllocation,

  /// Enable endpoint independent mapping.
  /// For more information see the [official documentation](https://docs.cloud.google.com/nat/docs/public-nat#specs-rfcs).
  final pulumi.Input<bool?>? enableEndpointIndependentMapping,

  /// Specifies the endpoint Types supported by the NAT Gateway.
  /// Supported values include:
  /// `ENDPOINT_TYPE_VM`, `ENDPOINT_TYPE_SWG`,
  /// `ENDPOINT_TYPE_MANAGED_PROXY_LB`.
  final pulumi.Input<List<String>?>? endpointTypes,

  /// Timeout (in seconds) for ICMP connections. Defaults to 30s if not set.
  final pulumi.Input<int?>? icmpIdleTimeoutSec,

  /// Self-links of NAT IPs to be used as initial value for creation alongside a RouterNatAddress resource.
  /// Conflicts with natIps and drainNatIps. Only valid if natIpAllocateOption is set to MANUAL_ONLY.
  final pulumi.Input<List<String>?>? initialNatIps,

  /// Configuration for logging on NAT
  /// Structure is documented below.
  final pulumi.Input<RouterNatLogConfig?>? logConfig,

  /// Maximum number of ports allocated to a VM from this NAT.
  /// This field can only be set when enableDynamicPortAllocation is enabled.
  final pulumi.Input<int?>? maxPortsPerVm,

  /// Minimum number of ports allocated to a VM from this NAT. Defaults to 64 for static port allocation and 32 dynamic port allocation if not set.
  final pulumi.Input<int?>? minPortsPerVm,

  /// Name of the NAT service. The name must be 1-63 characters long and
  /// comply with RFC1035.
  final pulumi.Input<String?>? name,

  /// One or more subnetwork NAT configurations whose traffic should be translated by NAT64 Gateway.
  /// Only used if `sourceSubnetworkIpRangesToNat64` is set to `LIST_OF_IPV6_SUBNETWORKS`
  /// Structure is documented below.
  final pulumi.Input<List<RouterNatNat64Subnetwork>?>? nat64Subnetworks,

  /// How external IPs should be allocated for this NAT. Valid values are
  /// `AUTO_ONLY` for only allowing NAT IPs allocated by Google Cloud
  /// Platform, or `MANUAL_ONLY` for only user-allocated NAT IP addresses.
  /// Possible values are: `MANUAL_ONLY`, `AUTO_ONLY`.
  final pulumi.Input<String?>? natIpAllocateOption,

  /// Self-links of NAT IPs. Only valid if natIpAllocateOption
  /// is set to MANUAL_ONLY.
  /// If this field is used alongside with a count created list of address resources `google_compute_address.foobar.*.self_link`,
  /// the access level resource for the address resource must have a `lifecycle` block with `createBeforeDestroy = true` so
  /// the number of resources can be increased/decreased without triggering the `resourceInUseByAnotherResource` error.
  final pulumi.Input<List<String>?>? natIps,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Region where the router and NAT reside.
  final pulumi.Input<String?>? region,

  /// The name of the Cloud Router in which this NAT will be configured.
  required final pulumi.Input<String> router,

  /// A list of rules associated with this NAT.
  /// Structure is documented below.
  final pulumi.Input<List<RouterNatRule>?>? rules,

  /// How NAT should be configured per Subnetwork.
  /// If `ALL_SUBNETWORKS_ALL_IP_RANGES`, all of the
  /// IP ranges in every Subnetwork are allowed to Nat.
  /// If `ALL_SUBNETWORKS_ALL_PRIMARY_IP_RANGES`, all of the primary IP
  /// ranges in every Subnetwork are allowed to Nat.
  /// `LIST_OF_SUBNETWORKS`: A list of Subnetworks are allowed to Nat
  /// (specified in the field subnetwork below). Note that if this field
  /// contains ALL_SUBNETWORKS_ALL_IP_RANGES or
  /// ALL_SUBNETWORKS_ALL_PRIMARY_IP_RANGES, then there should not be any
  /// other RouterNat section in any Router for this network in this region.
  /// Possible values are: `ALL_SUBNETWORKS_ALL_IP_RANGES`, `ALL_SUBNETWORKS_ALL_PRIMARY_IP_RANGES`, `LIST_OF_SUBNETWORKS`.
  required final pulumi.Input<String> sourceSubnetworkIpRangesToNat,

  /// Specify the Nat option for NAT64, which can take one of the following values:
  /// ALL_IPV6_SUBNETWORKS: All of the IP ranges in every Subnetwork are allowed to Nat.
  /// LIST_OF_IPV6_SUBNETWORKS: A list of Subnetworks are allowed to Nat (specified in the field nat64Subnetwork below).
  /// Note that if this field contains NAT64_ALL_V6_SUBNETWORKS no other Router.Nat section in this region can also enable NAT64 for any Subnetworks in this network.
  /// Other Router.Nat sections can still be present to enable NAT44 only.
  /// Possible values are: `ALL_IPV6_SUBNETWORKS`, `LIST_OF_IPV6_SUBNETWORKS`.
  final pulumi.Input<String?>? sourceSubnetworkIpRangesToNat64,

  /// One or more subnetwork NAT configurations. Only used if
  /// `sourceSubnetworkIpRangesToNat` is set to `LIST_OF_SUBNETWORKS`
  /// Structure is documented below.
  final pulumi.Input<List<RouterNatSubnetwork>?>? subnetworks,

  /// Timeout (in seconds) for TCP established connections.
  /// Defaults to 1200s if not set.
  final pulumi.Input<int?>? tcpEstablishedIdleTimeoutSec,

  /// Timeout (in seconds) for TCP connections that are in TIME_WAIT state.
  /// Defaults to 120s if not set.
  final pulumi.Input<int?>? tcpTimeWaitTimeoutSec,

  /// Timeout (in seconds) for TCP transitory connections.
  /// Defaults to 30s if not set.
  final pulumi.Input<int?>? tcpTransitoryIdleTimeoutSec,

  /// Indicates whether this NAT is used for public or private IP translation.
  /// If unspecified, it defaults to PUBLIC.
  /// If `PUBLIC` NAT used for public IP translation.
  /// If `PRIVATE` NAT used for private IP translation.
  /// Default value is `PUBLIC`.
  /// Possible values are: `PUBLIC`, `PRIVATE`.
  final pulumi.Input<String?>? type,

  /// Timeout (in seconds) for UDP connections. Defaults to 30s if not set.
  final pulumi.Input<int?>? udpIdleTimeoutSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoNetworkTier': ?autoNetworkTier,
      'deletionPolicy': ?deletionPolicy,
      'drainNatIps': ?drainNatIps,
      'enableDynamicPortAllocation': ?enableDynamicPortAllocation,
      'enableEndpointIndependentMapping': ?enableEndpointIndependentMapping,
      'endpointTypes': ?endpointTypes,
      'icmpIdleTimeoutSec': ?icmpIdleTimeoutSec,
      'initialNatIps': ?initialNatIps,
      'logConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RouterNatLogConfig,
            Map<String, dynamic>
          >(logConfig, (value) => value.toMap()),
      'maxPortsPerVm': ?maxPortsPerVm,
      'minPortsPerVm': ?minPortsPerVm,
      'name': ?name,
      'nat64Subnetworks':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterNatNat64Subnetwork>,
            List<Map<String, dynamic>>
          >(
            nat64Subnetworks,
            (value) =>
                pulumi.Input.encodeList<
                  RouterNatNat64Subnetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'natIpAllocateOption': ?natIpAllocateOption,
      'natIps': ?natIps,
      'project': ?project,
      'region': ?region,
      'router': router,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterNatRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<RouterNatRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sourceSubnetworkIpRangesToNat': sourceSubnetworkIpRangesToNat,
      'sourceSubnetworkIpRangesToNat64': ?sourceSubnetworkIpRangesToNat64,
      'subnetworks':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterNatSubnetwork>,
            List<Map<String, dynamic>>
          >(
            subnetworks,
            (value) =>
                pulumi.Input.encodeList<
                  RouterNatSubnetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tcpEstablishedIdleTimeoutSec': ?tcpEstablishedIdleTimeoutSec,
      'tcpTimeWaitTimeoutSec': ?tcpTimeWaitTimeoutSec,
      'tcpTransitoryIdleTimeoutSec': ?tcpTransitoryIdleTimeoutSec,
      'type': ?type,
      'udpIdleTimeoutSec': ?udpIdleTimeoutSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoNetworkTier: pulumi.decodeOptionalInput(
        map['autoNetworkTier'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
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
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      icmpIdleTimeoutSec: pulumi.decodeOptionalInput(
        map['icmpIdleTimeoutSec'],
        pulumi.decodeInt,
      ),
      initialNatIps: pulumi.decodeOptionalInput(
        map['initialNatIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logConfig: pulumi.decodeOptionalObjectInput(
        map['logConfig'],
        RouterNatLogConfig.fromMap,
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
      nat64Subnetworks: pulumi.decodeOptionalInput(
        map['nat64Subnetworks'],
        (value) =>
            pulumi.decodeObjectList(value, RouterNatNat64Subnetwork.fromMap),
      ),
      natIpAllocateOption: pulumi.decodeOptionalInput(
        map['natIpAllocateOption'],
        pulumi.decodeString,
      ),
      natIps: pulumi.decodeOptionalInput(
        map['natIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      router: pulumi.decodeInput(map['router'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, RouterNatRule.fromMap),
      ),
      sourceSubnetworkIpRangesToNat: pulumi.decodeInput(
        map['sourceSubnetworkIpRangesToNat'],
        pulumi.decodeString,
      ),
      sourceSubnetworkIpRangesToNat64: pulumi.decodeOptionalInput(
        map['sourceSubnetworkIpRangesToNat64'],
        pulumi.decodeString,
      ),
      subnetworks: pulumi.decodeOptionalInput(
        map['subnetworks'],
        (value) => pulumi.decodeObjectList(value, RouterNatSubnetwork.fromMap),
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
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      udpIdleTimeoutSec: pulumi.decodeOptionalInput(
        map['udpIdleTimeoutSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
