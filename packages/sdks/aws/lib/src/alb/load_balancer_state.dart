// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_access_logs.dart';
import 'load_balancer_connection_logs.dart';
import 'load_balancer_health_check_logs.dart';
import 'load_balancer_ipam_pools.dart';
import 'load_balancer_minimum_load_balancer_capacity.dart';
import 'load_balancer_subnet_mapping.dart';
import 'load_balancer_type.dart';

/// Input properties used for looking up and filtering LoadBalancer resources.
class const LoadBalancerState({
  /// Access Logs block. See below.
  final pulumi.Input<LoadBalancerAccessLogs?>? accessLogs,

  /// ARN of the load balancer.
  final pulumi.Input<String?>? arn,

  /// ARN suffix for use with CloudWatch Metrics.
  final pulumi.Input<String?>? arnSuffix,

  /// Client keep alive value in seconds. The valid range is 60-604800 seconds. The default is 3600 seconds.
  final pulumi.Input<int?>? clientKeepAlive,

  /// Connection Logs block. See below. Only valid for Load Balancers of type `application`.
  final pulumi.Input<LoadBalancerConnectionLogs?>? connectionLogs,

  /// ID of the customer owned ipv4 pool to use for this load balancer.
  final pulumi.Input<String?>? customerOwnedIpv4Pool,

  /// How the load balancer handles requests that might pose a security risk to an application due to HTTP desync. Valid values are `monitor`, `defensive` (default), `strictest`.
  final pulumi.Input<String?>? desyncMitigationMode,

  /// DNS name of the load balancer.
  /// * `subnet_mapping.*.outpost_id` - ID of the Outpost containing the load balancer.
  final pulumi.Input<String?>? dnsName,

  /// How traffic is distributed among the load balancer Availability Zones. Possible values are `anyAvailabilityZone` (default), `availabilityZoneAffinity`, or `partialAvailabilityZoneAffinity`. See   [Availability Zone DNS affinity](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/network-load-balancers.html#zonal-dns-affinity) for additional details. Only valid for `network` type load balancers.
  final pulumi.Input<String?>? dnsRecordClientRoutingPolicy,

  /// Whether HTTP headers with header fields that are not valid are removed by the load balancer (true) or routed to targets (false). The default is false. Elastic Load Balancing requires that message header names contain only alphanumeric characters and hyphens. Only valid for Load Balancers of type `application`.
  final pulumi.Input<bool?>? dropInvalidHeaderFields,

  /// If true, cross-zone load balancing of the load balancer will be enabled. For `network` and `gateway` type load balancers, this feature is disabled by default (`false`). For `application` load balancer this feature is always enabled (`true`) and cannot be disabled. Defaults to `false`.
  final pulumi.Input<bool?>? enableCrossZoneLoadBalancing,

  /// If true, deletion of the load balancer will be disabled via the AWS API. This will prevent this provider from deleting the load balancer. Defaults to `false`.
  final pulumi.Input<bool?>? enableDeletionProtection,

  /// Whether HTTP/2 is enabled in `application` load balancers. Defaults to `true`.
  final pulumi.Input<bool?>? enableHttp2,

  /// Whether to use an IPv6 prefix from each subnet for source NAT. `ipAddressType` must be `dualstack`. Valid values: `on`, `off`.
  final pulumi.Input<String?>? enablePrefixForIpv6SourceNat,

  /// Whether the two headers (`x-amzn-tls-version` and `x-amzn-tls-cipher-suite`), which contain information about the negotiated TLS version and cipher suite, are added to the client request before sending it to the target. Only valid for Load Balancers of type `application`. Defaults to `false`
  final pulumi.Input<bool?>? enableTlsVersionAndCipherSuiteHeaders,

  /// Whether to allow a WAF-enabled load balancer to route requests to targets if it is unable to forward the request to AWS WAF. Defaults to `false`.
  final pulumi.Input<bool?>? enableWafFailOpen,

  /// Whether the X-Forwarded-For header should preserve the source port that the client used to connect to the load balancer in `application` load balancers. Defaults to `false`.
  final pulumi.Input<bool?>? enableXffClientPort,

  /// Whether zonal shift is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? enableZonalShift,

  /// Whether inbound security group rules are enforced for traffic originating from a PrivateLink. Only valid for Load Balancers of type `network`. The possible values are `on` and `off`.
  final pulumi.Input<String?>?
  enforceSecurityGroupInboundRulesOnPrivateLinkTraffic,

  /// Health Check Logs block. See below. Only valid for Load Balancers of type `application`.
  final pulumi.Input<LoadBalancerHealthCheckLogs?>? healthCheckLogs,

  /// Time in seconds that the connection is allowed to be idle. Only valid for Load Balancers of type `application`. Default: 60.
  final pulumi.Input<int?>? idleTimeout,

  /// If true, the LB will be internal. Defaults to `false`.
  final pulumi.Input<bool?>? internal,

  /// Type of IP addresses used by the subnets for your load balancer. The possible values depend upon the load balancer type: `ipv4` (all load balancer types), `dualstack` (all load balancer types), and `dualstack-without-public-ipv4` (type `application` only).
  final pulumi.Input<dynamic>? ipAddressType,

  /// . The IPAM pools to use with the load balancer.  Only valid for Load Balancers of type `application`. See ipamPools for more information.
  final pulumi.Input<LoadBalancerIpamPools?>? ipamPools,

  /// Type of load balancer to create. Possible values are `application`, `gateway`, or `network`. The default value is `application`.
  final pulumi.Input<LoadBalancerType?>? loadBalancerType,

  /// Minimum capacity for a load balancer. Only valid for Load Balancers of type `application` or `network`.
  final pulumi.Input<LoadBalancerMinimumLoadBalancerCapacity?>?
  minimumLoadBalancerCapacity,

  /// Name of the LB. This name must be unique within your AWS account, can have a maximum of 32 characters, must contain only alphanumeric characters or hyphens, and must not begin or end with a hyphen. If not specified, this provider will autogenerate a name beginning with `tf-lb`.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// Whether the Application Load Balancer should preserve the Host header in the HTTP request and send it to the target without any change. Defaults to `false`.
  final pulumi.Input<bool?>? preserveHostHeader,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The number of secondary IP addresses to configure for your load balancer nodes. Only valid for Load Balancers of type `network`. The valid range is 0-7. When decreased, this will force a recreation of the resource. Default: `0`.
  final pulumi.Input<int?>? secondaryIpsAutoAssignedPerSubnet,

  /// List of security group IDs to assign to the LB. Only valid for Load Balancers of type `application` or `network`. For load balancers of type `network` security groups cannot be added if none are currently present, and cannot all be removed once added. If either of these conditions are met, this will force a recreation of the resource.
  final pulumi.Input<List<String>?>? securityGroups,

  /// Subnet mapping block. See below. For Load Balancers of type `network` subnet mappings can only be added.
  final pulumi.Input<List<LoadBalancerSubnetMapping>?>? subnetMappings,

  /// List of subnet IDs to attach to the LB. For Load Balancers of type `network` subnets can only be added (see [Availability Zones](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/network-load-balancers.html#availability-zones)), deleting a subnet for load balancers of type `network` will force a recreation of the resource.
  final pulumi.Input<List<String>?>? subnets,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<String?>? vpcId,

  /// Determines how the load balancer modifies the `X-Forwarded-For` header in the HTTP request before sending the request to the target. The possible values are `append`, `preserve`, and `remove`. Only valid for Load Balancers of type `application`. The default is `append`.
  ///
  /// &gt; **NOTE:** Please note that internal LBs can only use `ipv4` as the `ipAddressType`. You can only change to `dualstack` `ipAddressType` if the selected subnets are IPv6 enabled.
  ///
  /// &gt; **NOTE:** Please note that one of either `subnets` or `subnetMapping` is required.
  final pulumi.Input<String?>? xffHeaderProcessingMode,

  /// Canonical hosted zone ID of the load balancer (to be used in a Route 53 Alias record).
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLogs':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerAccessLogs,
            Map<String, dynamic>
          >(accessLogs, (value) => value.toMap()),
      'arn': ?arn,
      'arnSuffix': ?arnSuffix,
      'clientKeepAlive': ?clientKeepAlive,
      'connectionLogs':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerConnectionLogs,
            Map<String, dynamic>
          >(connectionLogs, (value) => value.toMap()),
      'customerOwnedIpv4Pool': ?customerOwnedIpv4Pool,
      'desyncMitigationMode': ?desyncMitigationMode,
      'dnsName': ?dnsName,
      'dnsRecordClientRoutingPolicy': ?dnsRecordClientRoutingPolicy,
      'dropInvalidHeaderFields': ?dropInvalidHeaderFields,
      'enableCrossZoneLoadBalancing': ?enableCrossZoneLoadBalancing,
      'enableDeletionProtection': ?enableDeletionProtection,
      'enableHttp2': ?enableHttp2,
      'enablePrefixForIpv6SourceNat': ?enablePrefixForIpv6SourceNat,
      'enableTlsVersionAndCipherSuiteHeaders':
          ?enableTlsVersionAndCipherSuiteHeaders,
      'enableWafFailOpen': ?enableWafFailOpen,
      'enableXffClientPort': ?enableXffClientPort,
      'enableZonalShift': ?enableZonalShift,
      'enforceSecurityGroupInboundRulesOnPrivateLinkTraffic':
          ?enforceSecurityGroupInboundRulesOnPrivateLinkTraffic,
      'healthCheckLogs':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerHealthCheckLogs,
            Map<String, dynamic>
          >(healthCheckLogs, (value) => value.toMap()),
      'idleTimeout': ?idleTimeout,
      'internal': ?internal,
      'ipAddressType': ?ipAddressType,
      'ipamPools':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerIpamPools,
            Map<String, dynamic>
          >(ipamPools, (value) => value.toMap()),
      'loadBalancerType':
          ?pulumi.Input.mapOptionalInputValue<LoadBalancerType, String>(
            loadBalancerType,
            (value) => value.wireValue,
          ),
      'minimumLoadBalancerCapacity':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerMinimumLoadBalancerCapacity,
            Map<String, dynamic>
          >(minimumLoadBalancerCapacity, (value) => value.toMap()),
      'name': ?name,
      'namePrefix': ?namePrefix,
      'preserveHostHeader': ?preserveHostHeader,
      'region': ?region,
      'secondaryIpsAutoAssignedPerSubnet': ?secondaryIpsAutoAssignedPerSubnet,
      'securityGroups': ?securityGroups,
      'subnetMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerSubnetMapping>,
            List<Map<String, dynamic>>
          >(
            subnetMappings,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerSubnetMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnets': ?subnets,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcId': ?vpcId,
      'xffHeaderProcessingMode': ?xffHeaderProcessingMode,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLogs: pulumi.decodeOptionalObjectInput(
        map['accessLogs'],
        LoadBalancerAccessLogs.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      arnSuffix: pulumi.decodeOptionalInput(
        map['arnSuffix'],
        pulumi.decodeString,
      ),
      clientKeepAlive: pulumi.decodeOptionalInput(
        map['clientKeepAlive'],
        pulumi.decodeInt,
      ),
      connectionLogs: pulumi.decodeOptionalObjectInput(
        map['connectionLogs'],
        LoadBalancerConnectionLogs.fromMap,
      ),
      customerOwnedIpv4Pool: pulumi.decodeOptionalInput(
        map['customerOwnedIpv4Pool'],
        pulumi.decodeString,
      ),
      desyncMitigationMode: pulumi.decodeOptionalInput(
        map['desyncMitigationMode'],
        pulumi.decodeString,
      ),
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      dnsRecordClientRoutingPolicy: pulumi.decodeOptionalInput(
        map['dnsRecordClientRoutingPolicy'],
        pulumi.decodeString,
      ),
      dropInvalidHeaderFields: pulumi.decodeOptionalInput(
        map['dropInvalidHeaderFields'],
        pulumi.decodeBool,
      ),
      enableCrossZoneLoadBalancing: pulumi.decodeOptionalInput(
        map['enableCrossZoneLoadBalancing'],
        pulumi.decodeBool,
      ),
      enableDeletionProtection: pulumi.decodeOptionalInput(
        map['enableDeletionProtection'],
        pulumi.decodeBool,
      ),
      enableHttp2: pulumi.decodeOptionalInput(
        map['enableHttp2'],
        pulumi.decodeBool,
      ),
      enablePrefixForIpv6SourceNat: pulumi.decodeOptionalInput(
        map['enablePrefixForIpv6SourceNat'],
        pulumi.decodeString,
      ),
      enableTlsVersionAndCipherSuiteHeaders: pulumi.decodeOptionalInput(
        map['enableTlsVersionAndCipherSuiteHeaders'],
        pulumi.decodeBool,
      ),
      enableWafFailOpen: pulumi.decodeOptionalInput(
        map['enableWafFailOpen'],
        pulumi.decodeBool,
      ),
      enableXffClientPort: pulumi.decodeOptionalInput(
        map['enableXffClientPort'],
        pulumi.decodeBool,
      ),
      enableZonalShift: pulumi.decodeOptionalInput(
        map['enableZonalShift'],
        pulumi.decodeBool,
      ),
      enforceSecurityGroupInboundRulesOnPrivateLinkTraffic: pulumi
          .decodeOptionalInput(
            map['enforceSecurityGroupInboundRulesOnPrivateLinkTraffic'],
            pulumi.decodeString,
          ),
      healthCheckLogs: pulumi.decodeOptionalObjectInput(
        map['healthCheckLogs'],
        LoadBalancerHealthCheckLogs.fromMap,
      ),
      idleTimeout: pulumi.decodeOptionalInput(
        map['idleTimeout'],
        pulumi.decodeInt,
      ),
      internal: pulumi.decodeOptionalInput(map['internal'], pulumi.decodeBool),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        (value) => value,
      ),
      ipamPools: pulumi.decodeOptionalObjectInput(
        map['ipamPools'],
        LoadBalancerIpamPools.fromMap,
      ),
      loadBalancerType: pulumi.decodeEnumOptionalInput(
        map['loadBalancerType'],
        LoadBalancerType.fromValue,
      ),
      minimumLoadBalancerCapacity: pulumi.decodeOptionalObjectInput(
        map['minimumLoadBalancerCapacity'],
        LoadBalancerMinimumLoadBalancerCapacity.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      preserveHostHeader: pulumi.decodeOptionalInput(
        map['preserveHostHeader'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secondaryIpsAutoAssignedPerSubnet: pulumi.decodeOptionalInput(
        map['secondaryIpsAutoAssignedPerSubnet'],
        pulumi.decodeInt,
      ),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetMappings: pulumi.decodeOptionalInput(
        map['subnetMappings'],
        (value) =>
            pulumi.decodeObjectList(value, LoadBalancerSubnetMapping.fromMap),
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      xffHeaderProcessingMode: pulumi.decodeOptionalInput(
        map['xffHeaderProcessingMode'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
