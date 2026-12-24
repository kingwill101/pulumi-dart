// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_connectivity_template_egress_network_config.dart';

/// {@template pulumi_networkservices_agent_connectivity_template_agent_connectivity_template_args_doc}
/// The set of arguments for AgentConnectivityTemplate.
/// {@endtemplate}
/// {@macro pulumi_networkservices_agent_connectivity_template_agent_connectivity_template_args_doc}
class const AgentConnectivityTemplateArgs({
  /// The path of the access.
  /// The path is immutable once set. Exactly one path can be set.
  /// Possible values are: `CLIENT_TO_AGENT`, `AGENT_TO_ANYWHERE`.
  required final pulumi.Input<String> accessPath,

  /// The types of network access provided to the gateway.
  /// Both PUBLIC and PRIVATE can be configured.
  /// Each value may be one of: `PUBLIC`, `PRIVATE`.
  final pulumi.Input<List<String>?>? accessTypes,

  /// The compute environment where the agent is hosted.
  /// Exactly one type of compute must be chosen.
  /// Possible values are: `GKE`, `CLOUD_RUN`.
  final pulumi.Input<String?>? agentCompute,

  /// Short name of the AgentConnectivityTemplate resource.
  required final pulumi.Input<String> agentConnectivityTemplateId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The deployment model for the gateway.
  /// Possible values are: `CENTRALIZED`, `AMBIENT`.
  final pulumi.Input<String?>? deploymentModel,

  /// A free-text description of the resource. Max length 1024 characters.
  final pulumi.Input<String?>? description,

  /// Configuration for egress network traffic.
  /// Structure is documented below.
  final pulumi.Input<AgentConnectivityTemplateEgressNetworkConfig?>?
  egressNetworkConfig,

  /// Set of label tags associated with the AgentConnectivityTemplate resource.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the AgentConnectivityTemplate.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPath': accessPath,
      'accessTypes': ?accessTypes,
      'agentCompute': ?agentCompute,
      'agentConnectivityTemplateId': agentConnectivityTemplateId,
      'deletionPolicy': ?deletionPolicy,
      'deploymentModel': ?deploymentModel,
      'description': ?description,
      'egressNetworkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentConnectivityTemplateEgressNetworkConfig,
            Map<String, dynamic>
          >(egressNetworkConfig, (value) => value.toMap()),
      'labels': ?labels,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPath: pulumi.decodeInput(map['accessPath'], pulumi.decodeString),
      accessTypes: pulumi.decodeOptionalInput(
        map['accessTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      agentCompute: pulumi.decodeOptionalInput(
        map['agentCompute'],
        pulumi.decodeString,
      ),
      agentConnectivityTemplateId: pulumi.decodeInput(
        map['agentConnectivityTemplateId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deploymentModel: pulumi.decodeOptionalInput(
        map['deploymentModel'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      egressNetworkConfig: pulumi.decodeOptionalObjectInput(
        map['egressNetworkConfig'],
        AgentConnectivityTemplateEgressNetworkConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
