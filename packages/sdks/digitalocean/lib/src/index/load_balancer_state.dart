// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_domain.dart';
import 'load_balancer_firewall.dart';
import 'load_balancer_forwarding_rule.dart';
import 'load_balancer_glb_settings.dart';
import 'load_balancer_healthcheck.dart';
import 'load_balancer_sticky_sessions.dart';

/// Input properties used for looking up and filtering LoadBalancer resources.
class const LoadBalancerState({
  /// **Deprecated** This field has been deprecated. You can no longer specify an algorithm for load balancers.
  /// or `leastConnections`. The default value is `roundRobin`.
  final pulumi.Input<dynamic>? algorithm,

  /// A boolean value indicating whether to disable automatic DNS record creation for Let's Encrypt certificates that are added to the load balancer. Default value is `false`.
  final pulumi.Input<bool?>? disableLetsEncryptDnsRecords,

  /// A list of `domains` required to ingress traffic to a Global Load Balancer. The `domains` block is documented below.
  final pulumi.Input<List<LoadBalancerDomain>?>? domains,

  /// A list of the IDs of each droplet to be attached to the Load Balancer.
  final pulumi.Input<List<int>?>? dropletIds,

  /// The name of a Droplet tag corresponding to Droplets to be assigned to the Load Balancer.
  final pulumi.Input<String?>? dropletTag,

  /// A boolean value indicating whether HTTP keepalive connections are maintained to target Droplets. Default value is `false`.
  final pulumi.Input<bool?>? enableBackendKeepalive,

  /// A boolean value indicating whether PROXY
  /// Protocol should be used to pass information from connecting client requests to
  /// the backend service. Default value is `false`.
  final pulumi.Input<bool?>? enableProxyProtocol,

  /// A block containing rules for allowing/denying traffic to the Load Balancer. The `firewall` block is documented below. Only 1 firewall is allowed.
  final pulumi.Input<LoadBalancerFirewall?>? firewall,

  /// A list of `forwardingRule` to be assigned to the
  /// Load Balancer. The `forwardingRule` block is documented below.
  final pulumi.Input<List<LoadBalancerForwardingRule>?>? forwardingRules,

  /// A block containing `glbSettings` required to define target rules for a Global Load Balancer. The `glbSettings` block is documented below.
  final pulumi.Input<LoadBalancerGlbSettings?>? glbSettings,

  /// A `healthcheck` block to be assigned to the
  /// Load Balancer. The `healthcheck` block is documented below. Only 1 healthcheck is allowed.
  final pulumi.Input<LoadBalancerHealthcheck?>? healthcheck,

  /// Specifies the idle timeout for HTTPS connections on the load balancer in seconds.
  final pulumi.Input<int?>? httpIdleTimeoutSeconds,

  /// The ip of the Load Balancer
  final pulumi.Input<String?>? ip,
  final pulumi.Input<String?>? ipv6,

  /// The uniform resource name for the Load Balancer
  final pulumi.Input<String?>? loadBalancerUrn,

  /// The Load Balancer name
  final pulumi.Input<String?>? name,

  /// The type of network the Load Balancer is accessible from. It must be either of `INTERNAL` or `EXTERNAL`. Defaults to `EXTERNAL`.
  final pulumi.Input<String?>? network,

  /// The network stack determines the allocation of ipv4/ipv6 addresses to the load balancer. It must be either of `IPV4` or `DUALSTACK`. Defaults to `IPV4`.
  final pulumi.Input<String?>? networkStack,

  /// The ID of the project that the load balancer is associated with. If no ID is provided at creation, the load balancer associates with the user's default project.
  final pulumi.Input<String?>? projectId,

  /// A boolean value indicating whether
  /// HTTP requests to the Load Balancer on port 80 will be redirected to HTTPS on port 443.
  /// Default value is `false`.
  final pulumi.Input<bool?>? redirectHttpToHttps,

  /// The region to start in
  final pulumi.Input<dynamic>? region,

  /// The size of the Load Balancer. It must be either `lb-small`, `lb-medium`, or `lb-large`. Defaults to `lb-small`. Only one of `size` or `sizeUnit` may be provided.
  final pulumi.Input<String?>? size,

  /// The size of the Load Balancer. It must be in the range (1, 200). Defaults to `1`. Only one of `size` or `sizeUnit` may be provided.
  final pulumi.Input<int?>? sizeUnit,
  final pulumi.Input<String?>? status,

  /// A `stickySessions` block to be assigned to the
  /// Load Balancer. The `stickySessions` block is documented below. Only 1 stickySessions block is allowed.
  final pulumi.Input<LoadBalancerStickySessions?>? stickySessions,

  /// The ID of the VPC subnet where the load balancer will be located. Must be a valid subnet in the specified VPC. Requires that `vpcUuid` is also set.
  final pulumi.Input<String?>? subnetUuid,

  /// A list of Load Balancer IDs to be attached behind a Global Load Balancer.
  final pulumi.Input<List<String>?>? targetLoadBalancerIds,

  /// The tls cipher policy controls the cipher suites to be used by the load balancer. It must be either of `DEFAULT` or `STRONG`. Defaults to `DEFAULT`.
  final pulumi.Input<String?>? tlsCipherPolicy,

  /// The type of the Load Balancer. It must be either of `REGIONAL`, `REGIONAL_NETWORK`, or `GLOBAL`. Defaults to `REGIONAL`.
  final pulumi.Input<String?>? type,

  /// The ID of the VPC where the load balancer will be located.
  final pulumi.Input<String?>? vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': ?algorithm,
      'disableLetsEncryptDnsRecords': ?disableLetsEncryptDnsRecords,
      'domains':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerDomain>,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dropletIds': ?dropletIds,
      'dropletTag': ?dropletTag,
      'enableBackendKeepalive': ?enableBackendKeepalive,
      'enableProxyProtocol': ?enableProxyProtocol,
      'firewall':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerFirewall,
            Map<String, dynamic>
          >(firewall, (value) => value.toMap()),
      'forwardingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerForwardingRule>,
            List<Map<String, dynamic>>
          >(
            forwardingRules,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerForwardingRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'glbSettings':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerGlbSettings,
            Map<String, dynamic>
          >(glbSettings, (value) => value.toMap()),
      'healthcheck':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerHealthcheck,
            Map<String, dynamic>
          >(healthcheck, (value) => value.toMap()),
      'httpIdleTimeoutSeconds': ?httpIdleTimeoutSeconds,
      'ip': ?ip,
      'ipv6': ?ipv6,
      'loadBalancerUrn': ?loadBalancerUrn,
      'name': ?name,
      'network': ?network,
      'networkStack': ?networkStack,
      'projectId': ?projectId,
      'redirectHttpToHttps': ?redirectHttpToHttps,
      'region': ?region,
      'size': ?size,
      'sizeUnit': ?sizeUnit,
      'status': ?status,
      'stickySessions':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerStickySessions,
            Map<String, dynamic>
          >(stickySessions, (value) => value.toMap()),
      'subnetUuid': ?subnetUuid,
      'targetLoadBalancerIds': ?targetLoadBalancerIds,
      'tlsCipherPolicy': ?tlsCipherPolicy,
      'type': ?type,
      'vpcUuid': ?vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeOptionalInput(map['algorithm'], (value) => value),
      disableLetsEncryptDnsRecords: pulumi.decodeOptionalInput(
        map['disableLetsEncryptDnsRecords'],
        pulumi.decodeBool,
      ),
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) => pulumi.decodeObjectList(value, LoadBalancerDomain.fromMap),
      ),
      dropletIds: pulumi.decodeOptionalInput(
        map['dropletIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      dropletTag: pulumi.decodeOptionalInput(
        map['dropletTag'],
        pulumi.decodeString,
      ),
      enableBackendKeepalive: pulumi.decodeOptionalInput(
        map['enableBackendKeepalive'],
        pulumi.decodeBool,
      ),
      enableProxyProtocol: pulumi.decodeOptionalInput(
        map['enableProxyProtocol'],
        pulumi.decodeBool,
      ),
      firewall: pulumi.decodeOptionalObjectInput(
        map['firewall'],
        LoadBalancerFirewall.fromMap,
      ),
      forwardingRules: pulumi.decodeOptionalInput(
        map['forwardingRules'],
        (value) =>
            pulumi.decodeObjectList(value, LoadBalancerForwardingRule.fromMap),
      ),
      glbSettings: pulumi.decodeOptionalObjectInput(
        map['glbSettings'],
        LoadBalancerGlbSettings.fromMap,
      ),
      healthcheck: pulumi.decodeOptionalObjectInput(
        map['healthcheck'],
        LoadBalancerHealthcheck.fromMap,
      ),
      httpIdleTimeoutSeconds: pulumi.decodeOptionalInput(
        map['httpIdleTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      ipv6: pulumi.decodeOptionalInput(map['ipv6'], pulumi.decodeString),
      loadBalancerUrn: pulumi.decodeOptionalInput(
        map['loadBalancerUrn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      networkStack: pulumi.decodeOptionalInput(
        map['networkStack'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      redirectHttpToHttps: pulumi.decodeOptionalInput(
        map['redirectHttpToHttps'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], (value) => value),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      sizeUnit: pulumi.decodeOptionalInput(map['sizeUnit'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      stickySessions: pulumi.decodeOptionalObjectInput(
        map['stickySessions'],
        LoadBalancerStickySessions.fromMap,
      ),
      subnetUuid: pulumi.decodeOptionalInput(
        map['subnetUuid'],
        pulumi.decodeString,
      ),
      targetLoadBalancerIds: pulumi.decodeOptionalInput(
        map['targetLoadBalancerIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tlsCipherPolicy: pulumi.decodeOptionalInput(
        map['tlsCipherPolicy'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vpcUuid: pulumi.decodeOptionalInput(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
