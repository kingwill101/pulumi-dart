// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'abort_info_response_networkmanagement_v1beta1.dart';
import 'app_engine_version_info_response_networkmanagement_v1beta1.dart';
import 'cloud_function_info_response_networkmanagement_v1beta1.dart';
import 'cloud_run_revision_info_response_networkmanagement_v1beta1.dart';
import 'cloud_sqlinstance_info_response_networkmanagement_v1beta1.dart';
import 'deliver_info_response_networkmanagement_v1beta1.dart';
import 'drop_info_response_networkmanagement_v1beta1.dart';
import 'endpoint_info_response_networkmanagement_v1beta1.dart';
import 'firewall_info_response_networkmanagement_v1beta1.dart';
import 'forward_info_response_networkmanagement_v1beta1.dart';
import 'forwarding_rule_info_response_networkmanagement_v1beta1.dart';
import 'gkemaster_info_response_networkmanagement_v1beta1.dart';
import 'google_service_info_response_networkmanagement_v1beta1.dart';
import 'instance_info_response_networkmanagement_v1beta1.dart';
import 'load_balancer_info_response_networkmanagement_v1beta1.dart';
import 'network_info_response_networkmanagement_v1beta1.dart';
import 'route_info_response_networkmanagement_v1beta1.dart';
import 'vpc_connector_info_response_networkmanagement_v1beta1.dart';
import 'vpn_gateway_info_response_networkmanagement_v1beta1.dart';
import 'vpn_tunnel_info_response_networkmanagement_v1beta1.dart';

/// A simulated forwarding path is composed of multiple steps. Each step has a well-defined state and an associated configuration.
class const StepResponseNetworkmanagementV1beta1({
  /// Display information of the final state "abort" and reason.
  required final pulumi.Input<AbortInfoResponseNetworkmanagementV1beta1> abort,

  /// Display information of an App Engine service version.
  required final pulumi.Input<
    AppEngineVersionInfoResponseNetworkmanagementV1beta1
  >
  appEngineVersion,

  /// This is a step that leads to the final state Drop.
  required final pulumi.Input<bool> causesDrop,

  /// Display information of a Cloud Function.
  required final pulumi.Input<CloudFunctionInfoResponseNetworkmanagementV1beta1>
  cloudFunction,

  /// Display information of a Cloud Run revision.
  required final pulumi.Input<
    CloudRunRevisionInfoResponseNetworkmanagementV1beta1
  >
  cloudRunRevision,

  /// Display information of a Cloud SQL instance.
  required final pulumi.Input<
    CloudSQLInstanceInfoResponseNetworkmanagementV1beta1
  >
  cloudSqlInstance,

  /// Display information of the final state "deliver" and reason.
  required final pulumi.Input<DeliverInfoResponseNetworkmanagementV1beta1>
  deliver,

  /// A description of the step. Usually this is a summary of the state.
  required final pulumi.Input<String> description,

  /// Display information of the final state "drop" and reason.
  required final pulumi.Input<DropInfoResponseNetworkmanagementV1beta1> drop,

  /// Display information of the source and destination under analysis. The endpoint information in an intermediate state may differ with the initial input, as it might be modified by state like NAT, or Connection Proxy.
  required final pulumi.Input<EndpointInfoResponseNetworkmanagementV1beta1>
  endpoint,

  /// Display information of a Compute Engine firewall rule.
  required final pulumi.Input<FirewallInfoResponseNetworkmanagementV1beta1>
  firewall,

  /// Display information of the final state "forward" and reason.
  required final pulumi.Input<ForwardInfoResponseNetworkmanagementV1beta1>
  forward,

  /// Display information of a Compute Engine forwarding rule.
  required final pulumi.Input<
    ForwardingRuleInfoResponseNetworkmanagementV1beta1
  >
  forwardingRule,

  /// Display information of a Google Kubernetes Engine cluster master.
  required final pulumi.Input<GKEMasterInfoResponseNetworkmanagementV1beta1>
  gkeMaster,

  /// Display information of a Google service
  required final pulumi.Input<GoogleServiceInfoResponseNetworkmanagementV1beta1>
  googleService,

  /// Display information of a Compute Engine instance.
  required final pulumi.Input<InstanceInfoResponseNetworkmanagementV1beta1>
  instance,

  /// Display information of the load balancers.
  required final pulumi.Input<LoadBalancerInfoResponseNetworkmanagementV1beta1>
  loadBalancer,

  /// Display information of a Google Cloud network.
  required final pulumi.Input<NetworkInfoResponseNetworkmanagementV1beta1>
  network,

  /// Project ID that contains the configuration this step is validating.
  required final pulumi.Input<String> project,

  /// Display information of a Compute Engine route.
  required final pulumi.Input<RouteInfoResponseNetworkmanagementV1beta1> route,

  /// Each step is in one of the pre-defined states.
  required final pulumi.Input<String> state,

  /// Display information of a VPC connector.
  required final pulumi.Input<VpcConnectorInfoResponseNetworkmanagementV1beta1>
  vpcConnector,

  /// Display information of a Compute Engine VPN gateway.
  required final pulumi.Input<VpnGatewayInfoResponseNetworkmanagementV1beta1>
  vpnGateway,

  /// Display information of a Compute Engine VPN tunnel.
  required final pulumi.Input<VpnTunnelInfoResponseNetworkmanagementV1beta1>
  vpnTunnel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abort':
          pulumi.Input.mapInputValue<
            AbortInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(abort, (value) => value.toMap()),
      'appEngineVersion':
          pulumi.Input.mapInputValue<
            AppEngineVersionInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(appEngineVersion, (value) => value.toMap()),
      'causesDrop': causesDrop,
      'cloudFunction':
          pulumi.Input.mapInputValue<
            CloudFunctionInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(cloudFunction, (value) => value.toMap()),
      'cloudRunRevision':
          pulumi.Input.mapInputValue<
            CloudRunRevisionInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(cloudRunRevision, (value) => value.toMap()),
      'cloudSqlInstance':
          pulumi.Input.mapInputValue<
            CloudSQLInstanceInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(cloudSqlInstance, (value) => value.toMap()),
      'deliver':
          pulumi.Input.mapInputValue<
            DeliverInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(deliver, (value) => value.toMap()),
      'description': description,
      'drop':
          pulumi.Input.mapInputValue<
            DropInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(drop, (value) => value.toMap()),
      'endpoint':
          pulumi.Input.mapInputValue<
            EndpointInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(endpoint, (value) => value.toMap()),
      'firewall':
          pulumi.Input.mapInputValue<
            FirewallInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(firewall, (value) => value.toMap()),
      'forward':
          pulumi.Input.mapInputValue<
            ForwardInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(forward, (value) => value.toMap()),
      'forwardingRule':
          pulumi.Input.mapInputValue<
            ForwardingRuleInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(forwardingRule, (value) => value.toMap()),
      'gkeMaster':
          pulumi.Input.mapInputValue<
            GKEMasterInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(gkeMaster, (value) => value.toMap()),
      'googleService':
          pulumi.Input.mapInputValue<
            GoogleServiceInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(googleService, (value) => value.toMap()),
      'instance':
          pulumi.Input.mapInputValue<
            InstanceInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(instance, (value) => value.toMap()),
      'loadBalancer':
          pulumi.Input.mapInputValue<
            LoadBalancerInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
      'network':
          pulumi.Input.mapInputValue<
            NetworkInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'project': project,
      'route':
          pulumi.Input.mapInputValue<
            RouteInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(route, (value) => value.toMap()),
      'state': state,
      'vpcConnector':
          pulumi.Input.mapInputValue<
            VpcConnectorInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(vpcConnector, (value) => value.toMap()),
      'vpnGateway':
          pulumi.Input.mapInputValue<
            VpnGatewayInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(vpnGateway, (value) => value.toMap()),
      'vpnTunnel':
          pulumi.Input.mapInputValue<
            VpnTunnelInfoResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(vpnTunnel, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abort: pulumi.decodeObjectInput(
        map['abort'],
        AbortInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      appEngineVersion: pulumi.decodeObjectInput(
        map['appEngineVersion'],
        AppEngineVersionInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      causesDrop: pulumi.decodeInput(map['causesDrop'], pulumi.decodeBool),
      cloudFunction: pulumi.decodeObjectInput(
        map['cloudFunction'],
        CloudFunctionInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      cloudRunRevision: pulumi.decodeObjectInput(
        map['cloudRunRevision'],
        CloudRunRevisionInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      cloudSqlInstance: pulumi.decodeObjectInput(
        map['cloudSqlInstance'],
        CloudSQLInstanceInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      deliver: pulumi.decodeObjectInput(
        map['deliver'],
        DeliverInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      drop: pulumi.decodeObjectInput(
        map['drop'],
        DropInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      endpoint: pulumi.decodeObjectInput(
        map['endpoint'],
        EndpointInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      firewall: pulumi.decodeObjectInput(
        map['firewall'],
        FirewallInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      forward: pulumi.decodeObjectInput(
        map['forward'],
        ForwardInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      forwardingRule: pulumi.decodeObjectInput(
        map['forwardingRule'],
        ForwardingRuleInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      gkeMaster: pulumi.decodeObjectInput(
        map['gkeMaster'],
        GKEMasterInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      googleService: pulumi.decodeObjectInput(
        map['googleService'],
        GoogleServiceInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      instance: pulumi.decodeObjectInput(
        map['instance'],
        InstanceInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      loadBalancer: pulumi.decodeObjectInput(
        map['loadBalancer'],
        LoadBalancerInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      network: pulumi.decodeObjectInput(
        map['network'],
        NetworkInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      route: pulumi.decodeObjectInput(
        map['route'],
        RouteInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      vpcConnector: pulumi.decodeObjectInput(
        map['vpcConnector'],
        VpcConnectorInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      vpnGateway: pulumi.decodeObjectInput(
        map['vpnGateway'],
        VpnGatewayInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
      vpnTunnel: pulumi.decodeObjectInput(
        map['vpnTunnel'],
        VpnTunnelInfoResponseNetworkmanagementV1beta1.fromMap,
      ),
    );
  }
}
