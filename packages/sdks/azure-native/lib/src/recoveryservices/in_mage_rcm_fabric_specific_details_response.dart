// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_details_response.dart';
import 'dra_details_response.dart';
import 'identity_provider_details_response.dart';
import 'mars_agent_details_response.dart';
import 'process_server_details_response.dart';
import 'push_installer_details_response.dart';
import 'rcm_proxy_details_response.dart';
import 'replication_agent_details_response.dart';
import 'reprotect_agent_details_response.dart';

/// InMageRcm fabric specific details.
class const InMageRcmFabricSpecificDetailsResponse({
  /// The list of agent details.
  required final pulumi.Input<List<AgentDetailsResponse>> agentDetails,

  /// The control plane Uri.
  required final pulumi.Input<String> controlPlaneUri,

  /// The data plane Uri.
  required final pulumi.Input<String> dataPlaneUri,

  /// The list of DRAs.
  required final pulumi.Input<List<DraDetailsResponse>> dras,

  /// Gets the class type. Overridden in derived classes.
  /// Expected value is 'InMageRcm'.
  required final pulumi.Input<String> instanceType,

  /// The list of Mars agents.
  required final pulumi.Input<List<MarsAgentDetailsResponse>> marsAgents,

  /// The ARM Id of the physical site.
  required final pulumi.Input<String> physicalSiteId,

  /// The list of process servers.
  required final pulumi.Input<List<ProcessServerDetailsResponse>>
  processServers,

  /// The list of push installers.
  required final pulumi.Input<List<PushInstallerDetailsResponse>>
  pushInstallers,

  /// The list of RCM proxies.
  required final pulumi.Input<List<RcmProxyDetailsResponse>> rcmProxies,

  /// The list of replication agents.
  required final pulumi.Input<List<ReplicationAgentDetailsResponse>>
  replicationAgents,

  /// The list of reprotect agents.
  required final pulumi.Input<List<ReprotectAgentDetailsResponse>>
  reprotectAgents,

  /// The service container Id.
  required final pulumi.Input<String> serviceContainerId,

  /// The service endpoint.
  required final pulumi.Input<String> serviceEndpoint,

  /// The service resource Id.
  required final pulumi.Input<String> serviceResourceId,

  /// The source agent identity details.
  final pulumi.Input<IdentityProviderDetailsResponse?>?
  sourceAgentIdentityDetails,

  /// The ARM Id of the VMware site.
  required final pulumi.Input<String> vmwareSiteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentDetails':
          pulumi.Input.mapInputValue<
            List<AgentDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            agentDetails,
            (value) =>
                pulumi.Input.encodeList<
                  AgentDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'controlPlaneUri': controlPlaneUri,
      'dataPlaneUri': dataPlaneUri,
      'dras':
          pulumi.Input.mapInputValue<
            List<DraDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            dras,
            (value) =>
                pulumi.Input.encodeList<
                  DraDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceType': instanceType,
      'marsAgents':
          pulumi.Input.mapInputValue<
            List<MarsAgentDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            marsAgents,
            (value) =>
                pulumi.Input.encodeList<
                  MarsAgentDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'physicalSiteId': physicalSiteId,
      'processServers':
          pulumi.Input.mapInputValue<
            List<ProcessServerDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            processServers,
            (value) =>
                pulumi.Input.encodeList<
                  ProcessServerDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pushInstallers':
          pulumi.Input.mapInputValue<
            List<PushInstallerDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            pushInstallers,
            (value) =>
                pulumi.Input.encodeList<
                  PushInstallerDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rcmProxies':
          pulumi.Input.mapInputValue<
            List<RcmProxyDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            rcmProxies,
            (value) =>
                pulumi.Input.encodeList<
                  RcmProxyDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'replicationAgents':
          pulumi.Input.mapInputValue<
            List<ReplicationAgentDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            replicationAgents,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicationAgentDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reprotectAgents':
          pulumi.Input.mapInputValue<
            List<ReprotectAgentDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            reprotectAgents,
            (value) =>
                pulumi.Input.encodeList<
                  ReprotectAgentDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceContainerId': serviceContainerId,
      'serviceEndpoint': serviceEndpoint,
      'serviceResourceId': serviceResourceId,
      'sourceAgentIdentityDetails':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityProviderDetailsResponse,
            Map<String, dynamic>
          >(sourceAgentIdentityDetails, (value) => value.toMap()),
      'vmwareSiteId': vmwareSiteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentDetails: pulumi.decodeInput(
        map['agentDetails'],
        (value) => pulumi.decodeObjectList(value, AgentDetailsResponse.fromMap),
      ),
      controlPlaneUri: pulumi.decodeInput(
        map['controlPlaneUri'],
        pulumi.decodeString,
      ),
      dataPlaneUri: pulumi.decodeInput(
        map['dataPlaneUri'],
        pulumi.decodeString,
      ),
      dras: pulumi.decodeInput(
        map['dras'],
        (value) => pulumi.decodeObjectList(value, DraDetailsResponse.fromMap),
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      marsAgents: pulumi.decodeInput(
        map['marsAgents'],
        (value) =>
            pulumi.decodeObjectList(value, MarsAgentDetailsResponse.fromMap),
      ),
      physicalSiteId: pulumi.decodeInput(
        map['physicalSiteId'],
        pulumi.decodeString,
      ),
      processServers: pulumi.decodeInput(
        map['processServers'],
        (value) => pulumi.decodeObjectList(
          value,
          ProcessServerDetailsResponse.fromMap,
        ),
      ),
      pushInstallers: pulumi.decodeInput(
        map['pushInstallers'],
        (value) => pulumi.decodeObjectList(
          value,
          PushInstallerDetailsResponse.fromMap,
        ),
      ),
      rcmProxies: pulumi.decodeInput(
        map['rcmProxies'],
        (value) =>
            pulumi.decodeObjectList(value, RcmProxyDetailsResponse.fromMap),
      ),
      replicationAgents: pulumi.decodeInput(
        map['replicationAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          ReplicationAgentDetailsResponse.fromMap,
        ),
      ),
      reprotectAgents: pulumi.decodeInput(
        map['reprotectAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          ReprotectAgentDetailsResponse.fromMap,
        ),
      ),
      serviceContainerId: pulumi.decodeInput(
        map['serviceContainerId'],
        pulumi.decodeString,
      ),
      serviceEndpoint: pulumi.decodeInput(
        map['serviceEndpoint'],
        pulumi.decodeString,
      ),
      serviceResourceId: pulumi.decodeInput(
        map['serviceResourceId'],
        pulumi.decodeString,
      ),
      sourceAgentIdentityDetails: pulumi.decodeOptionalObjectInput(
        map['sourceAgentIdentityDetails'],
        IdentityProviderDetailsResponse.fromMap,
      ),
      vmwareSiteId: pulumi.decodeInput(
        map['vmwareSiteId'],
        pulumi.decodeString,
      ),
    );
  }
}
