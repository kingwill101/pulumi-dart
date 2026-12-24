// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'insight_filters_aws_account_id.dart';
import 'insight_filters_aws_account_name.dart';
import 'insight_filters_company_name.dart';
import 'insight_filters_compliance_associated_standards_id.dart';
import 'insight_filters_compliance_security_control_id.dart';
import 'insight_filters_compliance_security_control_parameters_name.dart';
import 'insight_filters_compliance_security_control_parameters_value.dart';
import 'insight_filters_compliance_status.dart';
import 'insight_filters_confidence.dart';
import 'insight_filters_created_at.dart';
import 'insight_filters_criticality.dart';
import 'insight_filters_description.dart';
import 'insight_filters_finding_provider_fields_confidence.dart';
import 'insight_filters_finding_provider_fields_criticality.dart';
import 'insight_filters_finding_provider_fields_related_findings_id.dart';
import 'insight_filters_finding_provider_fields_related_findings_product_arn.dart';
import 'insight_filters_finding_provider_fields_severity_label.dart';
import 'insight_filters_finding_provider_fields_severity_original.dart';
import 'insight_filters_finding_provider_fields_type.dart';
import 'insight_filters_first_observed_at.dart';
import 'insight_filters_generator_id.dart';
import 'insight_filters_id.dart';
import 'insight_filters_keyword.dart';
import 'insight_filters_last_observed_at.dart';
import 'insight_filters_malware_name.dart';
import 'insight_filters_malware_path.dart';
import 'insight_filters_malware_state.dart';
import 'insight_filters_malware_type.dart';
import 'insight_filters_network_destination_domain.dart';
import 'insight_filters_network_destination_ipv4.dart';
import 'insight_filters_network_destination_ipv6.dart';
import 'insight_filters_network_destination_port.dart';
import 'insight_filters_network_direction.dart';
import 'insight_filters_network_protocol.dart';
import 'insight_filters_network_source_domain.dart';
import 'insight_filters_network_source_ipv4.dart';
import 'insight_filters_network_source_ipv6.dart';
import 'insight_filters_network_source_mac.dart';
import 'insight_filters_network_source_port.dart';
import 'insight_filters_note_text.dart';
import 'insight_filters_note_updated_at.dart';
import 'insight_filters_note_updated_by.dart';
import 'insight_filters_process_launched_at.dart';
import 'insight_filters_process_name.dart';
import 'insight_filters_process_parent_pid.dart';
import 'insight_filters_process_path.dart';
import 'insight_filters_process_pid.dart';
import 'insight_filters_process_terminated_at.dart';
import 'insight_filters_product_arn.dart';
import 'insight_filters_product_field.dart';
import 'insight_filters_product_name.dart';
import 'insight_filters_recommendation_text.dart';
import 'insight_filters_record_state.dart';
import 'insight_filters_related_findings_id.dart';
import 'insight_filters_related_findings_product_arn.dart';
import 'insight_filters_resource_aws_ec2_instance_iam_instance_profile_arn.dart';
import 'insight_filters_resource_aws_ec2_instance_image_id.dart';
import 'insight_filters_resource_aws_ec2_instance_ipv4_address.dart';
import 'insight_filters_resource_aws_ec2_instance_ipv6_address.dart';
import 'insight_filters_resource_aws_ec2_instance_key_name.dart';
import 'insight_filters_resource_aws_ec2_instance_launched_at.dart';
import 'insight_filters_resource_aws_ec2_instance_subnet_id.dart';
import 'insight_filters_resource_aws_ec2_instance_type.dart';
import 'insight_filters_resource_aws_ec2_instance_vpc_id.dart';
import 'insight_filters_resource_aws_iam_access_key_created_at.dart';
import 'insight_filters_resource_aws_iam_access_key_status.dart';
import 'insight_filters_resource_aws_iam_access_key_user_name.dart';
import 'insight_filters_resource_aws_s3_bucket_owner_id.dart';
import 'insight_filters_resource_aws_s3_bucket_owner_name.dart';
import 'insight_filters_resource_container_image_id.dart';
import 'insight_filters_resource_container_image_name.dart';
import 'insight_filters_resource_container_launched_at.dart';
import 'insight_filters_resource_container_name.dart';
import 'insight_filters_resource_details_other.dart';
import 'insight_filters_resource_id.dart';
import 'insight_filters_resource_partition.dart';
import 'insight_filters_resource_region.dart';
import 'insight_filters_resource_tag.dart';
import 'insight_filters_resource_type.dart';
import 'insight_filters_severity_label.dart';
import 'insight_filters_source_url.dart';
import 'insight_filters_threat_intel_indicator_category.dart';
import 'insight_filters_threat_intel_indicator_last_observed_at.dart';
import 'insight_filters_threat_intel_indicator_source.dart';
import 'insight_filters_threat_intel_indicator_source_url.dart';
import 'insight_filters_threat_intel_indicator_type.dart';
import 'insight_filters_threat_intel_indicator_value.dart';
import 'insight_filters_title.dart';
import 'insight_filters_type.dart';
import 'insight_filters_updated_at.dart';
import 'insight_filters_user_defined_value.dart';
import 'insight_filters_verification_state.dart';
import 'insight_filters_workflow_status.dart';

class const InsightFilters({
  /// AWS account ID that a finding is generated in. See String_Filter below for more details.
  final pulumi.Input<List<InsightFiltersAwsAccountId>?>? awsAccountIds,

  /// The name of the AWS account in which a finding is generated. See String_Filter below for more details.
  final pulumi.Input<List<InsightFiltersAwsAccountName>?>? awsAccountNames,

  /// The name of the findings provider (company) that owns the solution (product) that generates findings. See String_Filter below for more details.
  final pulumi.Input<List<InsightFiltersCompanyName>?>? companyNames,

  /// The unique identifier of a standard in which a control is enabled. See String_Filter below for more details.
  final pulumi.Input<List<InsightFiltersComplianceAssociatedStandardsId>?>?
  complianceAssociatedStandardsIds,

  /// The unique identifier of a control across standards. See String_Filter below for more details.
  final pulumi.Input<List<InsightFiltersComplianceSecurityControlId>?>?
  complianceSecurityControlIds,

  /// The unique identifier of a control across standards. See String_Filter below for more details.
  final pulumi.Input<
    List<InsightFiltersComplianceSecurityControlParametersName>?
  >?
  complianceSecurityControlParametersNames,

  /// The current value of a security control parameter. See String_Filter below for more details.
  final pulumi.Input<
    List<InsightFiltersComplianceSecurityControlParametersValue>?
  >?
  complianceSecurityControlParametersValues,

  /// Exclusive to findings that are generated as the result of a check run against a specific rule in a supported standard, such as CIS AWS Foundations. Contains security standard-related finding details. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersComplianceStatus>?>? complianceStatuses,

  /// A finding's confidence. Confidence is defined as the likelihood that a finding accurately identifies the behavior or issue that it was intended to identify. Confidence is scored on a 0-100 basis using a ratio scale, where 0 means zero percent confidence and 100 means 100 percent confidence. See Number Filter below for more details.
  final pulumi.Input<List<InsightFiltersConfidence>?>? confidences,

  /// An ISO8601-formatted timestamp that indicates when the security-findings provider captured the potential security issue that a finding captured. See Date Filter below for more details.
  final pulumi.Input<List<InsightFiltersCreatedAt>?>? createdAts,

  /// The level of importance assigned to the resources associated with the finding. A score of 0 means that the underlying resources have no criticality, and a score of 100 is reserved for the most critical resources. See Number Filter below for more details.
  final pulumi.Input<List<InsightFiltersCriticality>?>? criticalities,

  /// A finding's description. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersDescription>?>? descriptions,

  /// The finding provider value for the finding confidence. Confidence is defined as the likelihood that a finding accurately identifies the behavior or issue that it was intended to identify. Confidence is scored on a 0-100 basis using a ratio scale, where 0 means zero percent confidence and 100 means 100 percent confidence. See Number Filter below for more details.
  final pulumi.Input<List<InsightFiltersFindingProviderFieldsConfidence>?>?
  findingProviderFieldsConfidences,

  /// The finding provider value for the level of importance assigned to the resources associated with the findings. A score of 0 means that the underlying resources have no criticality, and a score of 100 is reserved for the most critical resources. See Number Filter below for more details.
  final pulumi.Input<List<InsightFiltersFindingProviderFieldsCriticality>?>?
  findingProviderFieldsCriticalities,

  /// The finding identifier of a related finding that is identified by the finding provider. See String Filter below for more details.
  final pulumi.Input<
    List<InsightFiltersFindingProviderFieldsRelatedFindingsId>?
  >?
  findingProviderFieldsRelatedFindingsIds,

  /// The ARN of the solution that generated a related finding that is identified by the finding provider. See String Filter below for more details.
  final pulumi.Input<
    List<InsightFiltersFindingProviderFieldsRelatedFindingsProductArn>?
  >?
  findingProviderFieldsRelatedFindingsProductArns,

  /// The finding provider value for the severity label. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersFindingProviderFieldsSeverityLabel>?>?
  findingProviderFieldsSeverityLabels,

  /// The finding provider's original value for the severity. See String Filter below for more details.
  final pulumi.Input<
    List<InsightFiltersFindingProviderFieldsSeverityOriginal>?
  >?
  findingProviderFieldsSeverityOriginals,

  /// One or more finding types that the finding provider assigned to the finding. Uses the format of `namespace/category/classifier` that classify a finding. Valid namespace values include: `Software and Configuration Checks`, `TTPs`, `Effects`, `Unusual Behaviors`, and `Sensitive Data Identifications`. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersFindingProviderFieldsType>?>?
  findingProviderFieldsTypes,

  /// An ISO8601-formatted timestamp that indicates when the security-findings provider first observed the potential security issue that a finding captured. See Date Filter below for more details.
  final pulumi.Input<List<InsightFiltersFirstObservedAt>?>? firstObservedAts,

  /// The identifier for the solution-specific component (a discrete unit of logic) that generated a finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersGeneratorId>?>? generatorIds,

  /// The security findings provider-specific identifier for a finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersId>?>? ids,

  /// A keyword for a finding. See Keyword Filter below for more details.
  final pulumi.Input<List<InsightFiltersKeyword>?>? keywords,

  /// An ISO8601-formatted timestamp that indicates when the security-findings provider most recently observed the potential security issue that a finding captured. See Date Filter below for more details.
  final pulumi.Input<List<InsightFiltersLastObservedAt>?>? lastObservedAts,

  /// The name of the malware that was observed. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersMalwareName>?>? malwareNames,

  /// The filesystem path of the malware that was observed. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersMalwarePath>?>? malwarePaths,

  /// The state of the malware that was observed. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersMalwareState>?>? malwareStates,

  /// The type of the malware that was observed. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersMalwareType>?>? malwareTypes,

  /// The destination domain of network-related information about a finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersNetworkDestinationDomain>?>?
  networkDestinationDomains,

  /// The destination IPv4 address of network-related information about a finding. See IP Filter below for more details.
  final pulumi.Input<List<InsightFiltersNetworkDestinationIpv4>?>?
  networkDestinationIpv4s,

  /// The destination IPv6 address of network-related information about a finding. See IP Filter below for more details.
  final pulumi.Input<List<InsightFiltersNetworkDestinationIpv6>?>?
  networkDestinationIpv6s,

  /// The destination port of network-related information about a finding. See Number Filter below for more details.
  final pulumi.Input<List<InsightFiltersNetworkDestinationPort>?>?
  networkDestinationPorts,

  /// Indicates the direction of network traffic associated with a finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersNetworkDirection>?>? networkDirections,

  /// The protocol of network-related information about a finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersNetworkProtocol>?>? networkProtocols,

  /// The source domain of network-related information about a finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersNetworkSourceDomain>?>?
  networkSourceDomains,

  /// The source IPv4 address of network-related information about a finding. See IP Filter below for more details.
  final pulumi.Input<List<InsightFiltersNetworkSourceIpv4>?>?
  networkSourceIpv4s,

  /// The source IPv6 address of network-related information about a finding. See IP Filter below for more details.
  final pulumi.Input<List<InsightFiltersNetworkSourceIpv6>?>?
  networkSourceIpv6s,

  /// The source media access control (MAC) address of network-related information about a finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersNetworkSourceMac>?>? networkSourceMacs,

  /// The source port of network-related information about a finding. See Number Filter below for more details.
  final pulumi.Input<List<InsightFiltersNetworkSourcePort>?>?
  networkSourcePorts,

  /// The text of a note. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersNoteText>?>? noteTexts,

  /// The timestamp of when the note was updated. See Date Filter below for more details.
  final pulumi.Input<List<InsightFiltersNoteUpdatedAt>?>? noteUpdatedAts,

  /// The principal that created a note. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersNoteUpdatedBy>?>? noteUpdatedBies,

  /// The date/time that the process was launched. See Date Filter below for more details.
  final pulumi.Input<List<InsightFiltersProcessLaunchedAt>?>?
  processLaunchedAts,

  /// The name of the process. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersProcessName>?>? processNames,

  /// The parent process ID. See Number Filter below for more details.
  final pulumi.Input<List<InsightFiltersProcessParentPid>?>? processParentPids,

  /// The path to the process executable. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersProcessPath>?>? processPaths,

  /// The process ID. See Number Filter below for more details.
  final pulumi.Input<List<InsightFiltersProcessPid>?>? processPids,

  /// The date/time that the process was terminated. See Date Filter below for more details.
  final pulumi.Input<List<InsightFiltersProcessTerminatedAt>?>?
  processTerminatedAts,

  /// The ARN generated by Security Hub that uniquely identifies a third-party company (security findings provider) after this provider's product (solution that generates findings) is registered with Security Hub. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersProductArn>?>? productArns,

  /// A data type where security-findings providers can include additional solution-specific details that aren't part of the defined `AwsSecurityFinding` format. See Map Filter below for more details.
  final pulumi.Input<List<InsightFiltersProductField>?>? productFields,

  /// The name of the solution (product) that generates findings. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersProductName>?>? productNames,

  /// The recommendation of what to do about the issue described in a finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersRecommendationText>?>?
  recommendationTexts,

  /// The updated record state for the finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersRecordState>?>? recordStates,

  /// The solution-generated identifier for a related finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersRelatedFindingsId>?>?
  relatedFindingsIds,

  /// The ARN of the solution that generated a related finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersRelatedFindingsProductArn>?>?
  relatedFindingsProductArns,

  /// The IAM profile ARN of the instance. See String Filter below for more details.
  final pulumi.Input<
    List<InsightFiltersResourceAwsEc2InstanceIamInstanceProfileArn>?
  >?
  resourceAwsEc2InstanceIamInstanceProfileArns,

  /// AMI ID of the instance. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceAwsEc2InstanceImageId>?>?
  resourceAwsEc2InstanceImageIds,

  /// The IPv4 addresses associated with the instance. See IP Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceAwsEc2InstanceIpv4Address>?>?
  resourceAwsEc2InstanceIpv4Addresses,

  /// The IPv6 addresses associated with the instance. See IP Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceAwsEc2InstanceIpv6Address>?>?
  resourceAwsEc2InstanceIpv6Addresses,

  /// The key name associated with the instance. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceAwsEc2InstanceKeyName>?>?
  resourceAwsEc2InstanceKeyNames,

  /// The date and time the instance was launched. See Date Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceAwsEc2InstanceLaunchedAt>?>?
  resourceAwsEc2InstanceLaunchedAts,

  /// The identifier of the subnet that the instance was launched in. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceAwsEc2InstanceSubnetId>?>?
  resourceAwsEc2InstanceSubnetIds,

  /// The instance type of the instance. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceAwsEc2InstanceType>?>?
  resourceAwsEc2InstanceTypes,

  /// The identifier of the VPC that the instance was launched in. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceAwsEc2InstanceVpcId>?>?
  resourceAwsEc2InstanceVpcIds,

  /// The creation date/time of the IAM access key related to a finding. See Date Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceAwsIamAccessKeyCreatedAt>?>?
  resourceAwsIamAccessKeyCreatedAts,

  /// The status of the IAM access key related to a finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceAwsIamAccessKeyStatus>?>?
  resourceAwsIamAccessKeyStatuses,

  /// The user associated with the IAM access key related to a finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceAwsIamAccessKeyUserName>?>?
  resourceAwsIamAccessKeyUserNames,

  /// The canonical user ID of the owner of the S3 bucket. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceAwsS3BucketOwnerId>?>?
  resourceAwsS3BucketOwnerIds,

  /// The display name of the owner of the S3 bucket. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceAwsS3BucketOwnerName>?>?
  resourceAwsS3BucketOwnerNames,

  /// The identifier of the image related to a finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceContainerImageId>?>?
  resourceContainerImageIds,

  /// The name of the image related to a finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceContainerImageName>?>?
  resourceContainerImageNames,

  /// The date/time that the container was started. See Date Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceContainerLaunchedAt>?>?
  resourceContainerLaunchedAts,

  /// The name of the container related to a finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceContainerName>?>?
  resourceContainerNames,

  /// The details of a resource that doesn't have a specific subfield for the resource type defined. See Map Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceDetailsOther>?>?
  resourceDetailsOthers,

  /// The canonical identifier for the given resource type. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceId>?>? resourceIds,

  /// The canonical AWS partition name that the Region is assigned to. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourcePartition>?>?
  resourcePartitions,

  /// The canonical AWS external Region name where this resource is located. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceRegion>?>? resourceRegions,

  /// A list of AWS tags associated with a resource at the time the finding was processed. See Map Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceTag>?>? resourceTags,

  /// Specifies the type of the resource that details are provided for. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersResourceType>?>? resourceTypes,

  /// The label of a finding's severity. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersSeverityLabel>?>? severityLabels,

  /// A URL that links to a page about the current finding in the security-findings provider's solution. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersSourceUrl>?>? sourceUrls,

  /// The category of a threat intelligence indicator. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersThreatIntelIndicatorCategory>?>?
  threatIntelIndicatorCategories,

  /// The date/time of the last observation of a threat intelligence indicator. See Date Filter below for more details.
  final pulumi.Input<List<InsightFiltersThreatIntelIndicatorLastObservedAt>?>?
  threatIntelIndicatorLastObservedAts,

  /// The URL for more details from the source of the threat intelligence. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersThreatIntelIndicatorSourceUrl>?>?
  threatIntelIndicatorSourceUrls,

  /// The source of the threat intelligence. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersThreatIntelIndicatorSource>?>?
  threatIntelIndicatorSources,

  /// The type of a threat intelligence indicator. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersThreatIntelIndicatorType>?>?
  threatIntelIndicatorTypes,

  /// The value of a threat intelligence indicator. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersThreatIntelIndicatorValue>?>?
  threatIntelIndicatorValues,

  /// A finding's title. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersTitle>?>? titles,

  /// A finding type in the format of `namespace/category/classifier` that classifies a finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersType>?>? types,

  /// An ISO8601-formatted timestamp that indicates when the security-findings provider last updated the finding record. See Date Filter below for more details.
  final pulumi.Input<List<InsightFiltersUpdatedAt>?>? updatedAts,

  /// A list of name/value string pairs associated with the finding. These are custom, user-defined fields added to a finding. See Map Filter below for more details.
  final pulumi.Input<List<InsightFiltersUserDefinedValue>?>? userDefinedValues,

  /// The veracity of a finding. See String Filter below for more details.
  final pulumi.Input<List<InsightFiltersVerificationState>?>?
  verificationStates,

  /// The status of the investigation into a finding. See Workflow Status Filter below for more details.
  final pulumi.Input<List<InsightFiltersWorkflowStatus>?>? workflowStatuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersAwsAccountId>,
            List<Map<String, dynamic>>
          >(
            awsAccountIds,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersAwsAccountId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'awsAccountNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersAwsAccountName>,
            List<Map<String, dynamic>>
          >(
            awsAccountNames,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersAwsAccountName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'companyNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersCompanyName>,
            List<Map<String, dynamic>>
          >(
            companyNames,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersCompanyName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'complianceAssociatedStandardsIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersComplianceAssociatedStandardsId>,
            List<Map<String, dynamic>>
          >(
            complianceAssociatedStandardsIds,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersComplianceAssociatedStandardsId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'complianceSecurityControlIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersComplianceSecurityControlId>,
            List<Map<String, dynamic>>
          >(
            complianceSecurityControlIds,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersComplianceSecurityControlId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'complianceSecurityControlParametersNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersComplianceSecurityControlParametersName>,
            List<Map<String, dynamic>>
          >(
            complianceSecurityControlParametersNames,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersComplianceSecurityControlParametersName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'complianceSecurityControlParametersValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersComplianceSecurityControlParametersValue>,
            List<Map<String, dynamic>>
          >(
            complianceSecurityControlParametersValues,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersComplianceSecurityControlParametersValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'complianceStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersComplianceStatus>,
            List<Map<String, dynamic>>
          >(
            complianceStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersComplianceStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'confidences':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersConfidence>,
            List<Map<String, dynamic>>
          >(
            confidences,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersConfidence,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersCreatedAt>,
            List<Map<String, dynamic>>
          >(
            createdAts,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersCreatedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'criticalities':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersCriticality>,
            List<Map<String, dynamic>>
          >(
            criticalities,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersCriticality,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'descriptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersDescription>,
            List<Map<String, dynamic>>
          >(
            descriptions,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersDescription,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'findingProviderFieldsConfidences':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersFindingProviderFieldsConfidence>,
            List<Map<String, dynamic>>
          >(
            findingProviderFieldsConfidences,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersFindingProviderFieldsConfidence,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'findingProviderFieldsCriticalities':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersFindingProviderFieldsCriticality>,
            List<Map<String, dynamic>>
          >(
            findingProviderFieldsCriticalities,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersFindingProviderFieldsCriticality,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'findingProviderFieldsRelatedFindingsIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersFindingProviderFieldsRelatedFindingsId>,
            List<Map<String, dynamic>>
          >(
            findingProviderFieldsRelatedFindingsIds,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersFindingProviderFieldsRelatedFindingsId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'findingProviderFieldsRelatedFindingsProductArns':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersFindingProviderFieldsRelatedFindingsProductArn>,
            List<Map<String, dynamic>>
          >(
            findingProviderFieldsRelatedFindingsProductArns,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersFindingProviderFieldsRelatedFindingsProductArn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'findingProviderFieldsSeverityLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersFindingProviderFieldsSeverityLabel>,
            List<Map<String, dynamic>>
          >(
            findingProviderFieldsSeverityLabels,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersFindingProviderFieldsSeverityLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'findingProviderFieldsSeverityOriginals':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersFindingProviderFieldsSeverityOriginal>,
            List<Map<String, dynamic>>
          >(
            findingProviderFieldsSeverityOriginals,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersFindingProviderFieldsSeverityOriginal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'findingProviderFieldsTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersFindingProviderFieldsType>,
            List<Map<String, dynamic>>
          >(
            findingProviderFieldsTypes,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersFindingProviderFieldsType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'firstObservedAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersFirstObservedAt>,
            List<Map<String, dynamic>>
          >(
            firstObservedAts,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersFirstObservedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'generatorIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersGeneratorId>,
            List<Map<String, dynamic>>
          >(
            generatorIds,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersGeneratorId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ids':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersId>,
            List<Map<String, dynamic>>
          >(
            ids,
            (value) =>
                pulumi.Input.encodeList<InsightFiltersId, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'keywords':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersKeyword>,
            List<Map<String, dynamic>>
          >(
            keywords,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersKeyword,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastObservedAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersLastObservedAt>,
            List<Map<String, dynamic>>
          >(
            lastObservedAts,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersLastObservedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'malwareNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersMalwareName>,
            List<Map<String, dynamic>>
          >(
            malwareNames,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersMalwareName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'malwarePaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersMalwarePath>,
            List<Map<String, dynamic>>
          >(
            malwarePaths,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersMalwarePath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'malwareStates':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersMalwareState>,
            List<Map<String, dynamic>>
          >(
            malwareStates,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersMalwareState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'malwareTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersMalwareType>,
            List<Map<String, dynamic>>
          >(
            malwareTypes,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersMalwareType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkDestinationDomains':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersNetworkDestinationDomain>,
            List<Map<String, dynamic>>
          >(
            networkDestinationDomains,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersNetworkDestinationDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkDestinationIpv4s':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersNetworkDestinationIpv4>,
            List<Map<String, dynamic>>
          >(
            networkDestinationIpv4s,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersNetworkDestinationIpv4,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkDestinationIpv6s':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersNetworkDestinationIpv6>,
            List<Map<String, dynamic>>
          >(
            networkDestinationIpv6s,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersNetworkDestinationIpv6,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkDestinationPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersNetworkDestinationPort>,
            List<Map<String, dynamic>>
          >(
            networkDestinationPorts,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersNetworkDestinationPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkDirections':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersNetworkDirection>,
            List<Map<String, dynamic>>
          >(
            networkDirections,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersNetworkDirection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkProtocols':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersNetworkProtocol>,
            List<Map<String, dynamic>>
          >(
            networkProtocols,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersNetworkProtocol,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkSourceDomains':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersNetworkSourceDomain>,
            List<Map<String, dynamic>>
          >(
            networkSourceDomains,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersNetworkSourceDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkSourceIpv4s':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersNetworkSourceIpv4>,
            List<Map<String, dynamic>>
          >(
            networkSourceIpv4s,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersNetworkSourceIpv4,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkSourceIpv6s':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersNetworkSourceIpv6>,
            List<Map<String, dynamic>>
          >(
            networkSourceIpv6s,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersNetworkSourceIpv6,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkSourceMacs':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersNetworkSourceMac>,
            List<Map<String, dynamic>>
          >(
            networkSourceMacs,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersNetworkSourceMac,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkSourcePorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersNetworkSourcePort>,
            List<Map<String, dynamic>>
          >(
            networkSourcePorts,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersNetworkSourcePort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'noteTexts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersNoteText>,
            List<Map<String, dynamic>>
          >(
            noteTexts,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersNoteText,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'noteUpdatedAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersNoteUpdatedAt>,
            List<Map<String, dynamic>>
          >(
            noteUpdatedAts,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersNoteUpdatedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'noteUpdatedBies':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersNoteUpdatedBy>,
            List<Map<String, dynamic>>
          >(
            noteUpdatedBies,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersNoteUpdatedBy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'processLaunchedAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersProcessLaunchedAt>,
            List<Map<String, dynamic>>
          >(
            processLaunchedAts,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersProcessLaunchedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'processNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersProcessName>,
            List<Map<String, dynamic>>
          >(
            processNames,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersProcessName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'processParentPids':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersProcessParentPid>,
            List<Map<String, dynamic>>
          >(
            processParentPids,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersProcessParentPid,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'processPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersProcessPath>,
            List<Map<String, dynamic>>
          >(
            processPaths,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersProcessPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'processPids':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersProcessPid>,
            List<Map<String, dynamic>>
          >(
            processPids,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersProcessPid,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'processTerminatedAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersProcessTerminatedAt>,
            List<Map<String, dynamic>>
          >(
            processTerminatedAts,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersProcessTerminatedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'productArns':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersProductArn>,
            List<Map<String, dynamic>>
          >(
            productArns,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersProductArn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'productFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersProductField>,
            List<Map<String, dynamic>>
          >(
            productFields,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersProductField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'productNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersProductName>,
            List<Map<String, dynamic>>
          >(
            productNames,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersProductName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recommendationTexts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersRecommendationText>,
            List<Map<String, dynamic>>
          >(
            recommendationTexts,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersRecommendationText,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recordStates':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersRecordState>,
            List<Map<String, dynamic>>
          >(
            recordStates,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersRecordState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'relatedFindingsIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersRelatedFindingsId>,
            List<Map<String, dynamic>>
          >(
            relatedFindingsIds,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersRelatedFindingsId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'relatedFindingsProductArns':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersRelatedFindingsProductArn>,
            List<Map<String, dynamic>>
          >(
            relatedFindingsProductArns,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersRelatedFindingsProductArn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceAwsEc2InstanceIamInstanceProfileArns':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceAwsEc2InstanceIamInstanceProfileArn>,
            List<Map<String, dynamic>>
          >(
            resourceAwsEc2InstanceIamInstanceProfileArns,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceAwsEc2InstanceIamInstanceProfileArn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceAwsEc2InstanceImageIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceAwsEc2InstanceImageId>,
            List<Map<String, dynamic>>
          >(
            resourceAwsEc2InstanceImageIds,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceAwsEc2InstanceImageId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceAwsEc2InstanceIpv4Addresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceAwsEc2InstanceIpv4Address>,
            List<Map<String, dynamic>>
          >(
            resourceAwsEc2InstanceIpv4Addresses,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceAwsEc2InstanceIpv4Address,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceAwsEc2InstanceIpv6Addresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceAwsEc2InstanceIpv6Address>,
            List<Map<String, dynamic>>
          >(
            resourceAwsEc2InstanceIpv6Addresses,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceAwsEc2InstanceIpv6Address,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceAwsEc2InstanceKeyNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceAwsEc2InstanceKeyName>,
            List<Map<String, dynamic>>
          >(
            resourceAwsEc2InstanceKeyNames,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceAwsEc2InstanceKeyName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceAwsEc2InstanceLaunchedAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceAwsEc2InstanceLaunchedAt>,
            List<Map<String, dynamic>>
          >(
            resourceAwsEc2InstanceLaunchedAts,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceAwsEc2InstanceLaunchedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceAwsEc2InstanceSubnetIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceAwsEc2InstanceSubnetId>,
            List<Map<String, dynamic>>
          >(
            resourceAwsEc2InstanceSubnetIds,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceAwsEc2InstanceSubnetId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceAwsEc2InstanceTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceAwsEc2InstanceType>,
            List<Map<String, dynamic>>
          >(
            resourceAwsEc2InstanceTypes,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceAwsEc2InstanceType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceAwsEc2InstanceVpcIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceAwsEc2InstanceVpcId>,
            List<Map<String, dynamic>>
          >(
            resourceAwsEc2InstanceVpcIds,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceAwsEc2InstanceVpcId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceAwsIamAccessKeyCreatedAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceAwsIamAccessKeyCreatedAt>,
            List<Map<String, dynamic>>
          >(
            resourceAwsIamAccessKeyCreatedAts,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceAwsIamAccessKeyCreatedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceAwsIamAccessKeyStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceAwsIamAccessKeyStatus>,
            List<Map<String, dynamic>>
          >(
            resourceAwsIamAccessKeyStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceAwsIamAccessKeyStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceAwsIamAccessKeyUserNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceAwsIamAccessKeyUserName>,
            List<Map<String, dynamic>>
          >(
            resourceAwsIamAccessKeyUserNames,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceAwsIamAccessKeyUserName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceAwsS3BucketOwnerIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceAwsS3BucketOwnerId>,
            List<Map<String, dynamic>>
          >(
            resourceAwsS3BucketOwnerIds,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceAwsS3BucketOwnerId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceAwsS3BucketOwnerNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceAwsS3BucketOwnerName>,
            List<Map<String, dynamic>>
          >(
            resourceAwsS3BucketOwnerNames,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceAwsS3BucketOwnerName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceContainerImageIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceContainerImageId>,
            List<Map<String, dynamic>>
          >(
            resourceContainerImageIds,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceContainerImageId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceContainerImageNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceContainerImageName>,
            List<Map<String, dynamic>>
          >(
            resourceContainerImageNames,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceContainerImageName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceContainerLaunchedAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceContainerLaunchedAt>,
            List<Map<String, dynamic>>
          >(
            resourceContainerLaunchedAts,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceContainerLaunchedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceContainerNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceContainerName>,
            List<Map<String, dynamic>>
          >(
            resourceContainerNames,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceContainerName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceDetailsOthers':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceDetailsOther>,
            List<Map<String, dynamic>>
          >(
            resourceDetailsOthers,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceDetailsOther,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceId>,
            List<Map<String, dynamic>>
          >(
            resourceIds,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourcePartitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourcePartition>,
            List<Map<String, dynamic>>
          >(
            resourcePartitions,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourcePartition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceRegions':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceRegion>,
            List<Map<String, dynamic>>
          >(
            resourceRegions,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceRegion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceTag>,
            List<Map<String, dynamic>>
          >(
            resourceTags,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersResourceType>,
            List<Map<String, dynamic>>
          >(
            resourceTypes,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersResourceType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'severityLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersSeverityLabel>,
            List<Map<String, dynamic>>
          >(
            severityLabels,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersSeverityLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceUrls':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersSourceUrl>,
            List<Map<String, dynamic>>
          >(
            sourceUrls,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersSourceUrl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'threatIntelIndicatorCategories':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersThreatIntelIndicatorCategory>,
            List<Map<String, dynamic>>
          >(
            threatIntelIndicatorCategories,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersThreatIntelIndicatorCategory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'threatIntelIndicatorLastObservedAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersThreatIntelIndicatorLastObservedAt>,
            List<Map<String, dynamic>>
          >(
            threatIntelIndicatorLastObservedAts,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersThreatIntelIndicatorLastObservedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'threatIntelIndicatorSourceUrls':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersThreatIntelIndicatorSourceUrl>,
            List<Map<String, dynamic>>
          >(
            threatIntelIndicatorSourceUrls,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersThreatIntelIndicatorSourceUrl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'threatIntelIndicatorSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersThreatIntelIndicatorSource>,
            List<Map<String, dynamic>>
          >(
            threatIntelIndicatorSources,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersThreatIntelIndicatorSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'threatIntelIndicatorTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersThreatIntelIndicatorType>,
            List<Map<String, dynamic>>
          >(
            threatIntelIndicatorTypes,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersThreatIntelIndicatorType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'threatIntelIndicatorValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersThreatIntelIndicatorValue>,
            List<Map<String, dynamic>>
          >(
            threatIntelIndicatorValues,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersThreatIntelIndicatorValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'titles':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersTitle>,
            List<Map<String, dynamic>>
          >(
            titles,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersTitle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'types':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersType>,
            List<Map<String, dynamic>>
          >(
            types,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersUpdatedAt>,
            List<Map<String, dynamic>>
          >(
            updatedAts,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersUpdatedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'userDefinedValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersUserDefinedValue>,
            List<Map<String, dynamic>>
          >(
            userDefinedValues,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersUserDefinedValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'verificationStates':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersVerificationState>,
            List<Map<String, dynamic>>
          >(
            verificationStates,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersVerificationState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workflowStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightFiltersWorkflowStatus>,
            List<Map<String, dynamic>>
          >(
            workflowStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  InsightFiltersWorkflowStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountIds: pulumi.decodeOptionalInput(
        map['awsAccountIds'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersAwsAccountId.fromMap),
      ),
      awsAccountNames: pulumi.decodeOptionalInput(
        map['awsAccountNames'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersAwsAccountName.fromMap,
        ),
      ),
      companyNames: pulumi.decodeOptionalInput(
        map['companyNames'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersCompanyName.fromMap),
      ),
      complianceAssociatedStandardsIds: pulumi.decodeOptionalInput(
        map['complianceAssociatedStandardsIds'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersComplianceAssociatedStandardsId.fromMap,
        ),
      ),
      complianceSecurityControlIds: pulumi.decodeOptionalInput(
        map['complianceSecurityControlIds'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersComplianceSecurityControlId.fromMap,
        ),
      ),
      complianceSecurityControlParametersNames: pulumi.decodeOptionalInput(
        map['complianceSecurityControlParametersNames'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersComplianceSecurityControlParametersName.fromMap,
        ),
      ),
      complianceSecurityControlParametersValues: pulumi.decodeOptionalInput(
        map['complianceSecurityControlParametersValues'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersComplianceSecurityControlParametersValue.fromMap,
        ),
      ),
      complianceStatuses: pulumi.decodeOptionalInput(
        map['complianceStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersComplianceStatus.fromMap,
        ),
      ),
      confidences: pulumi.decodeOptionalInput(
        map['confidences'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersConfidence.fromMap),
      ),
      createdAts: pulumi.decodeOptionalInput(
        map['createdAts'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersCreatedAt.fromMap),
      ),
      criticalities: pulumi.decodeOptionalInput(
        map['criticalities'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersCriticality.fromMap),
      ),
      descriptions: pulumi.decodeOptionalInput(
        map['descriptions'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersDescription.fromMap),
      ),
      findingProviderFieldsConfidences: pulumi.decodeOptionalInput(
        map['findingProviderFieldsConfidences'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersFindingProviderFieldsConfidence.fromMap,
        ),
      ),
      findingProviderFieldsCriticalities: pulumi.decodeOptionalInput(
        map['findingProviderFieldsCriticalities'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersFindingProviderFieldsCriticality.fromMap,
        ),
      ),
      findingProviderFieldsRelatedFindingsIds: pulumi.decodeOptionalInput(
        map['findingProviderFieldsRelatedFindingsIds'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersFindingProviderFieldsRelatedFindingsId.fromMap,
        ),
      ),
      findingProviderFieldsRelatedFindingsProductArns: pulumi
          .decodeOptionalInput(
            map['findingProviderFieldsRelatedFindingsProductArns'],
            (value) => pulumi.decodeObjectList(
              value,
              InsightFiltersFindingProviderFieldsRelatedFindingsProductArn
                  .fromMap,
            ),
          ),
      findingProviderFieldsSeverityLabels: pulumi.decodeOptionalInput(
        map['findingProviderFieldsSeverityLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersFindingProviderFieldsSeverityLabel.fromMap,
        ),
      ),
      findingProviderFieldsSeverityOriginals: pulumi.decodeOptionalInput(
        map['findingProviderFieldsSeverityOriginals'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersFindingProviderFieldsSeverityOriginal.fromMap,
        ),
      ),
      findingProviderFieldsTypes: pulumi.decodeOptionalInput(
        map['findingProviderFieldsTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersFindingProviderFieldsType.fromMap,
        ),
      ),
      firstObservedAts: pulumi.decodeOptionalInput(
        map['firstObservedAts'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersFirstObservedAt.fromMap,
        ),
      ),
      generatorIds: pulumi.decodeOptionalInput(
        map['generatorIds'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersGeneratorId.fromMap),
      ),
      ids: pulumi.decodeOptionalInput(
        map['ids'],
        (value) => pulumi.decodeObjectList(value, InsightFiltersId.fromMap),
      ),
      keywords: pulumi.decodeOptionalInput(
        map['keywords'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersKeyword.fromMap),
      ),
      lastObservedAts: pulumi.decodeOptionalInput(
        map['lastObservedAts'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersLastObservedAt.fromMap,
        ),
      ),
      malwareNames: pulumi.decodeOptionalInput(
        map['malwareNames'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersMalwareName.fromMap),
      ),
      malwarePaths: pulumi.decodeOptionalInput(
        map['malwarePaths'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersMalwarePath.fromMap),
      ),
      malwareStates: pulumi.decodeOptionalInput(
        map['malwareStates'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersMalwareState.fromMap),
      ),
      malwareTypes: pulumi.decodeOptionalInput(
        map['malwareTypes'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersMalwareType.fromMap),
      ),
      networkDestinationDomains: pulumi.decodeOptionalInput(
        map['networkDestinationDomains'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersNetworkDestinationDomain.fromMap,
        ),
      ),
      networkDestinationIpv4s: pulumi.decodeOptionalInput(
        map['networkDestinationIpv4s'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersNetworkDestinationIpv4.fromMap,
        ),
      ),
      networkDestinationIpv6s: pulumi.decodeOptionalInput(
        map['networkDestinationIpv6s'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersNetworkDestinationIpv6.fromMap,
        ),
      ),
      networkDestinationPorts: pulumi.decodeOptionalInput(
        map['networkDestinationPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersNetworkDestinationPort.fromMap,
        ),
      ),
      networkDirections: pulumi.decodeOptionalInput(
        map['networkDirections'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersNetworkDirection.fromMap,
        ),
      ),
      networkProtocols: pulumi.decodeOptionalInput(
        map['networkProtocols'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersNetworkProtocol.fromMap,
        ),
      ),
      networkSourceDomains: pulumi.decodeOptionalInput(
        map['networkSourceDomains'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersNetworkSourceDomain.fromMap,
        ),
      ),
      networkSourceIpv4s: pulumi.decodeOptionalInput(
        map['networkSourceIpv4s'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersNetworkSourceIpv4.fromMap,
        ),
      ),
      networkSourceIpv6s: pulumi.decodeOptionalInput(
        map['networkSourceIpv6s'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersNetworkSourceIpv6.fromMap,
        ),
      ),
      networkSourceMacs: pulumi.decodeOptionalInput(
        map['networkSourceMacs'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersNetworkSourceMac.fromMap,
        ),
      ),
      networkSourcePorts: pulumi.decodeOptionalInput(
        map['networkSourcePorts'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersNetworkSourcePort.fromMap,
        ),
      ),
      noteTexts: pulumi.decodeOptionalInput(
        map['noteTexts'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersNoteText.fromMap),
      ),
      noteUpdatedAts: pulumi.decodeOptionalInput(
        map['noteUpdatedAts'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersNoteUpdatedAt.fromMap),
      ),
      noteUpdatedBies: pulumi.decodeOptionalInput(
        map['noteUpdatedBies'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersNoteUpdatedBy.fromMap),
      ),
      processLaunchedAts: pulumi.decodeOptionalInput(
        map['processLaunchedAts'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersProcessLaunchedAt.fromMap,
        ),
      ),
      processNames: pulumi.decodeOptionalInput(
        map['processNames'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersProcessName.fromMap),
      ),
      processParentPids: pulumi.decodeOptionalInput(
        map['processParentPids'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersProcessParentPid.fromMap,
        ),
      ),
      processPaths: pulumi.decodeOptionalInput(
        map['processPaths'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersProcessPath.fromMap),
      ),
      processPids: pulumi.decodeOptionalInput(
        map['processPids'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersProcessPid.fromMap),
      ),
      processTerminatedAts: pulumi.decodeOptionalInput(
        map['processTerminatedAts'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersProcessTerminatedAt.fromMap,
        ),
      ),
      productArns: pulumi.decodeOptionalInput(
        map['productArns'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersProductArn.fromMap),
      ),
      productFields: pulumi.decodeOptionalInput(
        map['productFields'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersProductField.fromMap),
      ),
      productNames: pulumi.decodeOptionalInput(
        map['productNames'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersProductName.fromMap),
      ),
      recommendationTexts: pulumi.decodeOptionalInput(
        map['recommendationTexts'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersRecommendationText.fromMap,
        ),
      ),
      recordStates: pulumi.decodeOptionalInput(
        map['recordStates'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersRecordState.fromMap),
      ),
      relatedFindingsIds: pulumi.decodeOptionalInput(
        map['relatedFindingsIds'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersRelatedFindingsId.fromMap,
        ),
      ),
      relatedFindingsProductArns: pulumi.decodeOptionalInput(
        map['relatedFindingsProductArns'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersRelatedFindingsProductArn.fromMap,
        ),
      ),
      resourceAwsEc2InstanceIamInstanceProfileArns: pulumi.decodeOptionalInput(
        map['resourceAwsEc2InstanceIamInstanceProfileArns'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceAwsEc2InstanceIamInstanceProfileArn.fromMap,
        ),
      ),
      resourceAwsEc2InstanceImageIds: pulumi.decodeOptionalInput(
        map['resourceAwsEc2InstanceImageIds'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceAwsEc2InstanceImageId.fromMap,
        ),
      ),
      resourceAwsEc2InstanceIpv4Addresses: pulumi.decodeOptionalInput(
        map['resourceAwsEc2InstanceIpv4Addresses'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceAwsEc2InstanceIpv4Address.fromMap,
        ),
      ),
      resourceAwsEc2InstanceIpv6Addresses: pulumi.decodeOptionalInput(
        map['resourceAwsEc2InstanceIpv6Addresses'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceAwsEc2InstanceIpv6Address.fromMap,
        ),
      ),
      resourceAwsEc2InstanceKeyNames: pulumi.decodeOptionalInput(
        map['resourceAwsEc2InstanceKeyNames'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceAwsEc2InstanceKeyName.fromMap,
        ),
      ),
      resourceAwsEc2InstanceLaunchedAts: pulumi.decodeOptionalInput(
        map['resourceAwsEc2InstanceLaunchedAts'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceAwsEc2InstanceLaunchedAt.fromMap,
        ),
      ),
      resourceAwsEc2InstanceSubnetIds: pulumi.decodeOptionalInput(
        map['resourceAwsEc2InstanceSubnetIds'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceAwsEc2InstanceSubnetId.fromMap,
        ),
      ),
      resourceAwsEc2InstanceTypes: pulumi.decodeOptionalInput(
        map['resourceAwsEc2InstanceTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceAwsEc2InstanceType.fromMap,
        ),
      ),
      resourceAwsEc2InstanceVpcIds: pulumi.decodeOptionalInput(
        map['resourceAwsEc2InstanceVpcIds'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceAwsEc2InstanceVpcId.fromMap,
        ),
      ),
      resourceAwsIamAccessKeyCreatedAts: pulumi.decodeOptionalInput(
        map['resourceAwsIamAccessKeyCreatedAts'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceAwsIamAccessKeyCreatedAt.fromMap,
        ),
      ),
      resourceAwsIamAccessKeyStatuses: pulumi.decodeOptionalInput(
        map['resourceAwsIamAccessKeyStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceAwsIamAccessKeyStatus.fromMap,
        ),
      ),
      resourceAwsIamAccessKeyUserNames: pulumi.decodeOptionalInput(
        map['resourceAwsIamAccessKeyUserNames'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceAwsIamAccessKeyUserName.fromMap,
        ),
      ),
      resourceAwsS3BucketOwnerIds: pulumi.decodeOptionalInput(
        map['resourceAwsS3BucketOwnerIds'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceAwsS3BucketOwnerId.fromMap,
        ),
      ),
      resourceAwsS3BucketOwnerNames: pulumi.decodeOptionalInput(
        map['resourceAwsS3BucketOwnerNames'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceAwsS3BucketOwnerName.fromMap,
        ),
      ),
      resourceContainerImageIds: pulumi.decodeOptionalInput(
        map['resourceContainerImageIds'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceContainerImageId.fromMap,
        ),
      ),
      resourceContainerImageNames: pulumi.decodeOptionalInput(
        map['resourceContainerImageNames'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceContainerImageName.fromMap,
        ),
      ),
      resourceContainerLaunchedAts: pulumi.decodeOptionalInput(
        map['resourceContainerLaunchedAts'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceContainerLaunchedAt.fromMap,
        ),
      ),
      resourceContainerNames: pulumi.decodeOptionalInput(
        map['resourceContainerNames'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceContainerName.fromMap,
        ),
      ),
      resourceDetailsOthers: pulumi.decodeOptionalInput(
        map['resourceDetailsOthers'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceDetailsOther.fromMap,
        ),
      ),
      resourceIds: pulumi.decodeOptionalInput(
        map['resourceIds'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersResourceId.fromMap),
      ),
      resourcePartitions: pulumi.decodeOptionalInput(
        map['resourcePartitions'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourcePartition.fromMap,
        ),
      ),
      resourceRegions: pulumi.decodeOptionalInput(
        map['resourceRegions'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersResourceRegion.fromMap,
        ),
      ),
      resourceTags: pulumi.decodeOptionalInput(
        map['resourceTags'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersResourceTag.fromMap),
      ),
      resourceTypes: pulumi.decodeOptionalInput(
        map['resourceTypes'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersResourceType.fromMap),
      ),
      severityLabels: pulumi.decodeOptionalInput(
        map['severityLabels'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersSeverityLabel.fromMap),
      ),
      sourceUrls: pulumi.decodeOptionalInput(
        map['sourceUrls'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersSourceUrl.fromMap),
      ),
      threatIntelIndicatorCategories: pulumi.decodeOptionalInput(
        map['threatIntelIndicatorCategories'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersThreatIntelIndicatorCategory.fromMap,
        ),
      ),
      threatIntelIndicatorLastObservedAts: pulumi.decodeOptionalInput(
        map['threatIntelIndicatorLastObservedAts'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersThreatIntelIndicatorLastObservedAt.fromMap,
        ),
      ),
      threatIntelIndicatorSourceUrls: pulumi.decodeOptionalInput(
        map['threatIntelIndicatorSourceUrls'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersThreatIntelIndicatorSourceUrl.fromMap,
        ),
      ),
      threatIntelIndicatorSources: pulumi.decodeOptionalInput(
        map['threatIntelIndicatorSources'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersThreatIntelIndicatorSource.fromMap,
        ),
      ),
      threatIntelIndicatorTypes: pulumi.decodeOptionalInput(
        map['threatIntelIndicatorTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersThreatIntelIndicatorType.fromMap,
        ),
      ),
      threatIntelIndicatorValues: pulumi.decodeOptionalInput(
        map['threatIntelIndicatorValues'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersThreatIntelIndicatorValue.fromMap,
        ),
      ),
      titles: pulumi.decodeOptionalInput(
        map['titles'],
        (value) => pulumi.decodeObjectList(value, InsightFiltersTitle.fromMap),
      ),
      types: pulumi.decodeOptionalInput(
        map['types'],
        (value) => pulumi.decodeObjectList(value, InsightFiltersType.fromMap),
      ),
      updatedAts: pulumi.decodeOptionalInput(
        map['updatedAts'],
        (value) =>
            pulumi.decodeObjectList(value, InsightFiltersUpdatedAt.fromMap),
      ),
      userDefinedValues: pulumi.decodeOptionalInput(
        map['userDefinedValues'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersUserDefinedValue.fromMap,
        ),
      ),
      verificationStates: pulumi.decodeOptionalInput(
        map['verificationStates'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersVerificationState.fromMap,
        ),
      ),
      workflowStatuses: pulumi.decodeOptionalInput(
        map['workflowStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightFiltersWorkflowStatus.fromMap,
        ),
      ),
    );
  }
}
