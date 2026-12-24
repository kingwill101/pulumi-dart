// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent.dart';

/// Input properties used for looking up and filtering DataAnalyticsDataAgent resources.
class const DataAnalyticsDataAgentState({
  /// Output only. The time when the data agent was created.
  final pulumi.Input<String?>? createTime,

  /// Required. The ID to use for the DataAgent, which becomes the final component
  /// of the resource name. The ID must start with a lowercase letter and may
  /// contain lowercase letters, digits, underscores, and hyphens, up to 63
  /// characters in total.
  final pulumi.Input<String?>? dataAgentId,

  /// Data analytics agent configuration.
  /// Structure is documented below.
  final pulumi.Input<DataAnalyticsDataAgentDataAnalyticsAgent?>?
  dataAnalyticsAgent,

  /// Output only. The time the data agent was soft deleted.
  final pulumi.Input<String?>? deleteTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. Description of the agent. Must be between 1 and 1024 characters.
  final pulumi.Input<String?>? description,

  /// Optional. User friendly display name. Must be between 1 and 256 characters.
  final pulumi.Input<String?>? displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Optional. Customer managed encryption key (CMEK) to use for encrypting the
  /// DataAgent resources. Cloud KMS CryptoKeys must reside in the same location
  /// as the DataAgent. The expected format is
  /// projects/*/locations/*/keyRings/*/cryptoKeys/*.
  final pulumi.Input<String?>? kmsKey,

  /// Optional. Labels to help users filter related agents.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the DataAgent.
  final pulumi.Input<String?>? location,

  /// Output only. Identifier. The unique resource name of a DataAgent.
  /// Format: projects/{project}/locations/{location}/dataAgents/{dataAgentId}
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Output only. Timestamp in UTC of when this data agent is considered expired.
  final pulumi.Input<String?>? purgeTime,

  /// Output only. The time when the data agent was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'dataAgentId': ?dataAgentId,
      'dataAnalyticsAgent':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgent,
            Map<String, dynamic>
          >(dataAnalyticsAgent, (value) => value.toMap()),
      'deleteTime': ?deleteTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'kmsKey': ?kmsKey,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'purgeTime': ?purgeTime,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dataAgentId: pulumi.decodeOptionalInput(
        map['dataAgentId'],
        pulumi.decodeString,
      ),
      dataAnalyticsAgent: pulumi.decodeOptionalObjectInput(
        map['dataAnalyticsAgent'],
        DataAnalyticsDataAgentDataAnalyticsAgent.fromMap,
      ),
      deleteTime: pulumi.decodeOptionalInput(
        map['deleteTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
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
      purgeTime: pulumi.decodeOptionalInput(
        map['purgeTime'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
