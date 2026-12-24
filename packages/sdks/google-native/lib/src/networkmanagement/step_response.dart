// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'abort_info_response.dart';
import 'app_engine_version_info_response.dart';
import 'cloud_function_info_response.dart';
import 'cloud_run_revision_info_response.dart';
import 'cloud_sqlinstance_info_response.dart';
import 'deliver_info_response.dart';
import 'drop_info_response.dart';
import 'endpoint_info_response.dart';
import 'firewall_info_response.dart';
import 'forward_info_response.dart';
import 'forwarding_rule_info_response.dart';
import 'gkemaster_info_response.dart';
import 'google_service_info_response.dart';
import 'instance_info_response.dart';
import 'load_balancer_info_response.dart';
import 'network_info_response.dart';
import 'route_info_response.dart';
import 'vpc_connector_info_response.dart';
import 'vpn_gateway_info_response.dart';
import 'vpn_tunnel_info_response.dart';

/// A simulated forwarding path is composed of multiple steps. Each step has a well-defined state and an associated configuration.
class const StepResponse({
  /// Display information of the final state "abort" and reason.
  required final pulumi.Input<AbortInfoResponse> abort,

  /// Display information of an App Engine service version.
  required final pulumi.Input<AppEngineVersionInfoResponse> appEngineVersion,

  /// This is a step that leads to the final state Drop.
  required final pulumi.Input<bool> causesDrop,

  /// Display information of a Cloud Function.
  required final pulumi.Input<CloudFunctionInfoResponse> cloudFunction,

  /// Display information of a Cloud Run revision.
  required final pulumi.Input<CloudRunRevisionInfoResponse> cloudRunRevision,

  /// Display information of a Cloud SQL instance.
  required final pulumi.Input<CloudSQLInstanceInfoResponse> cloudSqlInstance,

  /// Display information of the final state "deliver" and reason.
  required final pulumi.Input<DeliverInfoResponse> deliver,

  /// A description of the step. Usually this is a summary of the state.
  required final pulumi.Input<String> description,

  /// Display information of the final state "drop" and reason.
  required final pulumi.Input<DropInfoResponse> drop,

  /// Display information of the source and destination under analysis. The endpoint information in an intermediate state may differ with the initial input, as it might be modified by state like NAT, or Connection Proxy.
  required final pulumi.Input<EndpointInfoResponse> endpoint,

  /// Display information of a Compute Engine firewall rule.
  required final pulumi.Input<FirewallInfoResponse> firewall,

  /// Display information of the final state "forward" and reason.
  required final pulumi.Input<ForwardInfoResponse> forward,

  /// Display information of a Compute Engine forwarding rule.
  required final pulumi.Input<ForwardingRuleInfoResponse> forwardingRule,

  /// Display information of a Google Kubernetes Engine cluster master.
  required final pulumi.Input<GKEMasterInfoResponse> gkeMaster,

  /// Display information of a Google service
  required final pulumi.Input<GoogleServiceInfoResponse> googleService,

  /// Display information of a Compute Engine instance.
  required final pulumi.Input<InstanceInfoResponse> instance,

  /// Display information of the load balancers.
  required final pulumi.Input<LoadBalancerInfoResponse> loadBalancer,

  /// Display information of a Google Cloud network.
  required final pulumi.Input<NetworkInfoResponse> network,

  /// Project ID that contains the configuration this step is validating.
  required final pulumi.Input<String> project,

  /// Display information of a Compute Engine route.
  required final pulumi.Input<RouteInfoResponse> route,

  /// Each step is in one of the pre-defined states.
  required final pulumi.Input<String> state,

  /// Display information of a VPC connector.
  required final pulumi.Input<VpcConnectorInfoResponse> vpcConnector,

  /// Display information of a Compute Engine VPN gateway.
  required final pulumi.Input<VpnGatewayInfoResponse> vpnGateway,

  /// Display information of a Compute Engine VPN tunnel.
  required final pulumi.Input<VpnTunnelInfoResponse> vpnTunnel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abort':
          pulumi.Input.mapInputValue<AbortInfoResponse, Map<String, dynamic>>(
            abort,
            (value) => value.toMap(),
          ),
      'appEngineVersion':
          pulumi.Input.mapInputValue<
            AppEngineVersionInfoResponse,
            Map<String, dynamic>
          >(appEngineVersion, (value) => value.toMap()),
      'causesDrop': causesDrop,
      'cloudFunction':
          pulumi.Input.mapInputValue<
            CloudFunctionInfoResponse,
            Map<String, dynamic>
          >(cloudFunction, (value) => value.toMap()),
      'cloudRunRevision':
          pulumi.Input.mapInputValue<
            CloudRunRevisionInfoResponse,
            Map<String, dynamic>
          >(cloudRunRevision, (value) => value.toMap()),
      'cloudSqlInstance':
          pulumi.Input.mapInputValue<
            CloudSQLInstanceInfoResponse,
            Map<String, dynamic>
          >(cloudSqlInstance, (value) => value.toMap()),
      'deliver':
          pulumi.Input.mapInputValue<DeliverInfoResponse, Map<String, dynamic>>(
            deliver,
            (value) => value.toMap(),
          ),
      'description': description,
      'drop':
          pulumi.Input.mapInputValue<DropInfoResponse, Map<String, dynamic>>(
            drop,
            (value) => value.toMap(),
          ),
      'endpoint':
          pulumi.Input.mapInputValue<
            EndpointInfoResponse,
            Map<String, dynamic>
          >(endpoint, (value) => value.toMap()),
      'firewall':
          pulumi.Input.mapInputValue<
            FirewallInfoResponse,
            Map<String, dynamic>
          >(firewall, (value) => value.toMap()),
      'forward':
          pulumi.Input.mapInputValue<ForwardInfoResponse, Map<String, dynamic>>(
            forward,
            (value) => value.toMap(),
          ),
      'forwardingRule':
          pulumi.Input.mapInputValue<
            ForwardingRuleInfoResponse,
            Map<String, dynamic>
          >(forwardingRule, (value) => value.toMap()),
      'gkeMaster':
          pulumi.Input.mapInputValue<
            GKEMasterInfoResponse,
            Map<String, dynamic>
          >(gkeMaster, (value) => value.toMap()),
      'googleService':
          pulumi.Input.mapInputValue<
            GoogleServiceInfoResponse,
            Map<String, dynamic>
          >(googleService, (value) => value.toMap()),
      'instance':
          pulumi.Input.mapInputValue<
            InstanceInfoResponse,
            Map<String, dynamic>
          >(instance, (value) => value.toMap()),
      'loadBalancer':
          pulumi.Input.mapInputValue<
            LoadBalancerInfoResponse,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
      'network':
          pulumi.Input.mapInputValue<NetworkInfoResponse, Map<String, dynamic>>(
            network,
            (value) => value.toMap(),
          ),
      'project': project,
      'route':
          pulumi.Input.mapInputValue<RouteInfoResponse, Map<String, dynamic>>(
            route,
            (value) => value.toMap(),
          ),
      'state': state,
      'vpcConnector':
          pulumi.Input.mapInputValue<
            VpcConnectorInfoResponse,
            Map<String, dynamic>
          >(vpcConnector, (value) => value.toMap()),
      'vpnGateway':
          pulumi.Input.mapInputValue<
            VpnGatewayInfoResponse,
            Map<String, dynamic>
          >(vpnGateway, (value) => value.toMap()),
      'vpnTunnel':
          pulumi.Input.mapInputValue<
            VpnTunnelInfoResponse,
            Map<String, dynamic>
          >(vpnTunnel, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abort: pulumi.decodeObjectInput(map['abort'], AbortInfoResponse.fromMap),
      appEngineVersion: pulumi.decodeObjectInput(
        map['appEngineVersion'],
        AppEngineVersionInfoResponse.fromMap,
      ),
      causesDrop: pulumi.decodeInput(map['causesDrop'], pulumi.decodeBool),
      cloudFunction: pulumi.decodeObjectInput(
        map['cloudFunction'],
        CloudFunctionInfoResponse.fromMap,
      ),
      cloudRunRevision: pulumi.decodeObjectInput(
        map['cloudRunRevision'],
        CloudRunRevisionInfoResponse.fromMap,
      ),
      cloudSqlInstance: pulumi.decodeObjectInput(
        map['cloudSqlInstance'],
        CloudSQLInstanceInfoResponse.fromMap,
      ),
      deliver: pulumi.decodeObjectInput(
        map['deliver'],
        DeliverInfoResponse.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      drop: pulumi.decodeObjectInput(map['drop'], DropInfoResponse.fromMap),
      endpoint: pulumi.decodeObjectInput(
        map['endpoint'],
        EndpointInfoResponse.fromMap,
      ),
      firewall: pulumi.decodeObjectInput(
        map['firewall'],
        FirewallInfoResponse.fromMap,
      ),
      forward: pulumi.decodeObjectInput(
        map['forward'],
        ForwardInfoResponse.fromMap,
      ),
      forwardingRule: pulumi.decodeObjectInput(
        map['forwardingRule'],
        ForwardingRuleInfoResponse.fromMap,
      ),
      gkeMaster: pulumi.decodeObjectInput(
        map['gkeMaster'],
        GKEMasterInfoResponse.fromMap,
      ),
      googleService: pulumi.decodeObjectInput(
        map['googleService'],
        GoogleServiceInfoResponse.fromMap,
      ),
      instance: pulumi.decodeObjectInput(
        map['instance'],
        InstanceInfoResponse.fromMap,
      ),
      loadBalancer: pulumi.decodeObjectInput(
        map['loadBalancer'],
        LoadBalancerInfoResponse.fromMap,
      ),
      network: pulumi.decodeObjectInput(
        map['network'],
        NetworkInfoResponse.fromMap,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      route: pulumi.decodeObjectInput(map['route'], RouteInfoResponse.fromMap),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      vpcConnector: pulumi.decodeObjectInput(
        map['vpcConnector'],
        VpcConnectorInfoResponse.fromMap,
      ),
      vpnGateway: pulumi.decodeObjectInput(
        map['vpnGateway'],
        VpnGatewayInfoResponse.fromMap,
      ),
      vpnTunnel: pulumi.decodeObjectInput(
        map['vpnTunnel'],
        VpnTunnelInfoResponse.fromMap,
      ),
    );
  }
}
