// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_connectivity_template_egress_network_config.dart';

/// Input properties used for looking up and filtering AgentConnectivityTemplate resources.
class const AgentConnectivityTemplateState({
  /// The path of the access.
  /// The path is immutable once set. Exactly one path can be set.
  /// Possible values are: `CLIENT_TO_AGENT`, `AGENT_TO_ANYWHERE`.
  final pulumi.Input<String?>? accessPath,

  /// The types of network access provided to the gateway.
  /// Both PUBLIC and PRIVATE can be configured.
  /// Each value may be one of: `PUBLIC`, `PRIVATE`.
  final pulumi.Input<List<String>?>? accessTypes,

  /// The compute environment where the agent is hosted.
  /// Exactly one type of compute must be chosen.
  /// Possible values are: `GKE`, `CLOUD_RUN`.
  final pulumi.Input<String?>? agentCompute,

  /// Short name of the AgentConnectivityTemplate resource.
  final pulumi.Input<String?>? agentConnectivityTemplateId,

  /// The timestamp when the resource was created.
  final pulumi.Input<String?>? createTime,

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

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Configuration for egress network traffic.
  /// Structure is documented below.
  final pulumi.Input<AgentConnectivityTemplateEgressNetworkConfig?>?
  egressNetworkConfig,

  /// Etag of the resource.
  /// If this is provided, it must match the server's etag. If the provided etag
  /// does not match the server's etag, the request will fail with a 409 ABORTED
  /// error.
  final pulumi.Input<String?>? etag,

  /// Set of label tags associated with the AgentConnectivityTemplate resource.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the AgentConnectivityTemplate.
  final pulumi.Input<String?>? location,

  /// Identifier. Name of the resource.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The timestamp when the resource was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPath': ?accessPath,
      'accessTypes': ?accessTypes,
      'agentCompute': ?agentCompute,
      'agentConnectivityTemplateId': ?agentConnectivityTemplateId,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'deploymentModel': ?deploymentModel,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'egressNetworkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentConnectivityTemplateEgressNetworkConfig,
            Map<String, dynamic>
          >(egressNetworkConfig, (value) => value.toMap()),
      'etag': ?etag,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPath: pulumi.decodeOptionalInput(
        map['accessPath'],
        pulumi.decodeString,
      ),
      accessTypes: pulumi.decodeOptionalInput(
        map['accessTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      agentCompute: pulumi.decodeOptionalInput(
        map['agentCompute'],
        pulumi.decodeString,
      ),
      agentConnectivityTemplateId: pulumi.decodeOptionalInput(
        map['agentConnectivityTemplateId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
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
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      egressNetworkConfig: pulumi.decodeOptionalObjectInput(
        map['egressNetworkConfig'],
        AgentConnectivityTemplateEgressNetworkConfig.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
