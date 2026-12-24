// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanagement_organization_vpc_flow_logs_config_organization_vpc_flow_logs_config_args_doc}
/// The set of arguments for OrganizationVpcFlowLogsConfig.
/// {@endtemplate}
/// {@macro pulumi_networkmanagement_organization_vpc_flow_logs_config_organization_vpc_flow_logs_config_args_doc}
class const OrganizationVpcFlowLogsConfigArgs({
  /// Optional. The aggregation interval for the logs. Default value is
  /// INTERVAL_5_SEC.   Possible values: INTERVAL_5_SEC INTERVAL_30_SEC INTERVAL_1_MIN INTERVAL_5_MIN INTERVAL_10_MIN INTERVAL_15_MIN
  final pulumi.Input<String?>? aggregationInterval,

  /// Determines whether to include cross project annotations in the logs.
  /// This field is available only for organization configurations. If not
  /// specified in org configs will be set to CROSS_PROJECT_METADATA_ENABLED.
  /// Possible values:
  /// CROSS_PROJECT_METADATA_ENABLED
  /// CROSS_PROJECT_METADATA_DISABLED
  /// Possible values are: `CROSS_PROJECT_METADATA_ENABLED`, `CROSS_PROJECT_METADATA_DISABLED`.
  final pulumi.Input<String?>? crossProjectMetadata,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. The user-supplied description of the VPC Flow Logs configuration. Maximum
  /// of 512 characters.
  final pulumi.Input<String?>? description,

  /// Optional. Export filter used to define which VPC Flow Logs should be logged.
  final pulumi.Input<String?>? filterExpr,

  /// Optional. The value of the field must be in (0, 1]. The sampling rate
  /// of VPC Flow Logs where 1.0 means all collected logs are reported. Setting the
  /// sampling rate to 0.0 is not allowed. If you want to disable VPC Flow Logs, use
  /// the state field instead. Default value is 1.0
  final pulumi.Input<double?>? flowSampling,

  /// Optional. Resource labels to represent the user-provided metadata.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource
  /// within its parent collection as described in https://google.aip.dev/122. See documentation
  /// for resource type `networkmanagement.googleapis.com/VpcFlowLogsConfig`.
  required final pulumi.Input<String> location,

  /// Optional. Configures whether all, none or a subset of metadata fields
  /// should be added to the reported VPC flow logs. Default value is INCLUDE_ALL_METADATA.
  /// Possible values:  METADATA_UNSPECIFIED INCLUDE_ALL_METADATA EXCLUDE_ALL_METADATA CUSTOM_METADATA
  final pulumi.Input<String?>? metadata,

  /// Optional. Custom metadata fields to include in the reported VPC flow
  /// logs. Can only be specified if \"metadata\" was set to CUSTOM_METADATA.
  final pulumi.Input<List<String>?>? metadataFields,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> organization,

  /// Optional. The state of the VPC Flow Log configuration. Default value
  /// is ENABLED. When creating a new configuration, it must be enabled.
  /// Possible values: ENABLED DISABLED
  final pulumi.Input<String?>? state,

  /// Required. ID of the `VpcFlowLogsConfig`.
  required final pulumi.Input<String> vpcFlowLogsConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationInterval': ?aggregationInterval,
      'crossProjectMetadata': ?crossProjectMetadata,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'filterExpr': ?filterExpr,
      'flowSampling': ?flowSampling,
      'labels': ?labels,
      'location': location,
      'metadata': ?metadata,
      'metadataFields': ?metadataFields,
      'organization': organization,
      'state': ?state,
      'vpcFlowLogsConfigId': vpcFlowLogsConfigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationInterval: pulumi.decodeOptionalInput(
        map['aggregationInterval'],
        pulumi.decodeString,
      ),
      crossProjectMetadata: pulumi.decodeOptionalInput(
        map['crossProjectMetadata'],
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
      filterExpr: pulumi.decodeOptionalInput(
        map['filterExpr'],
        pulumi.decodeString,
      ),
      flowSampling: pulumi.decodeOptionalInput(
        map['flowSampling'],
        pulumi.decodeNumber,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      metadataFields: pulumi.decodeOptionalInput(
        map['metadataFields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      vpcFlowLogsConfigId: pulumi.decodeInput(
        map['vpcFlowLogsConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
