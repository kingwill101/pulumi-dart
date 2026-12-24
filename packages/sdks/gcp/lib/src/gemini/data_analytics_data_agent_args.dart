// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent.dart';

/// {@template pulumi_gemini_data_analytics_data_agent_data_analytics_data_agent_args_doc}
/// The set of arguments for DataAnalyticsDataAgent.
/// {@endtemplate}
/// {@macro pulumi_gemini_data_analytics_data_agent_data_analytics_data_agent_args_doc}
class const DataAnalyticsDataAgentArgs({
  /// Required. The ID to use for the DataAgent, which becomes the final component
  /// of the resource name. The ID must start with a lowercase letter and may
  /// contain lowercase letters, digits, underscores, and hyphens, up to 63
  /// characters in total.
  required final pulumi.Input<String> dataAgentId,

  /// Data analytics agent configuration.
  /// Structure is documented below.
  final pulumi.Input<DataAnalyticsDataAgentDataAnalyticsAgent?>?
  dataAnalyticsAgent,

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
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataAgentId': dataAgentId,
      'dataAnalyticsAgent':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgent,
            Map<String, dynamic>
          >(dataAnalyticsAgent, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'kmsKey': ?kmsKey,
      'labels': ?labels,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataAgentId: pulumi.decodeInput(map['dataAgentId'], pulumi.decodeString),
      dataAnalyticsAgent: pulumi.decodeOptionalObjectInput(
        map['dataAnalyticsAgent'],
        DataAnalyticsDataAgentDataAnalyticsAgent.fromMap,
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
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
