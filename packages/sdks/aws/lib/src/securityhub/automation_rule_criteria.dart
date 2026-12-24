// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_criteria_aws_account_id.dart';
import 'automation_rule_criteria_aws_account_name.dart';
import 'automation_rule_criteria_company_name.dart';
import 'automation_rule_criteria_compliance_associated_standards_id.dart';
import 'automation_rule_criteria_compliance_security_control_id.dart';
import 'automation_rule_criteria_compliance_status.dart';
import 'automation_rule_criteria_confidence.dart';
import 'automation_rule_criteria_created_at.dart';
import 'automation_rule_criteria_criticality.dart';
import 'automation_rule_criteria_description.dart';
import 'automation_rule_criteria_first_observed_at.dart';
import 'automation_rule_criteria_generator_id.dart';
import 'automation_rule_criteria_id.dart';
import 'automation_rule_criteria_last_observed_at.dart';
import 'automation_rule_criteria_note_text.dart';
import 'automation_rule_criteria_note_updated_at.dart';
import 'automation_rule_criteria_note_updated_by.dart';
import 'automation_rule_criteria_product_arn.dart';
import 'automation_rule_criteria_product_name.dart';
import 'automation_rule_criteria_record_state.dart';
import 'automation_rule_criteria_related_findings_id.dart';
import 'automation_rule_criteria_related_findings_product_arn.dart';
import 'automation_rule_criteria_resource_application_arn.dart';
import 'automation_rule_criteria_resource_application_name.dart';
import 'automation_rule_criteria_resource_details_other.dart';
import 'automation_rule_criteria_resource_id.dart';
import 'automation_rule_criteria_resource_partition.dart';
import 'automation_rule_criteria_resource_region.dart';
import 'automation_rule_criteria_resource_tag.dart';
import 'automation_rule_criteria_resource_type.dart';
import 'automation_rule_criteria_severity_label.dart';
import 'automation_rule_criteria_source_url.dart';
import 'automation_rule_criteria_title.dart';
import 'automation_rule_criteria_type.dart';
import 'automation_rule_criteria_updated_at.dart';
import 'automation_rule_criteria_user_defined_field.dart';
import 'automation_rule_criteria_verification_state.dart';
import 'automation_rule_criteria_workflow_status.dart';

class const AutomationRuleCriteria({
  /// The AWS account ID in which a finding was generated. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaAwsAccountId>?>? awsAccountIds,

  /// The name of the AWS account in which a finding was generated. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaAwsAccountName>?>?
  awsAccountNames,

  /// The name of the company for the product that generated the finding. For control-based findings, the company is AWS. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaCompanyName>?>? companyNames,

  /// The unique identifier of a standard in which a control is enabled. Documented below.
  final pulumi.Input<
    List<AutomationRuleCriteriaComplianceAssociatedStandardsId>?
  >?
  complianceAssociatedStandardsIds,

  /// The security control ID for which a finding was generated. Security control IDs are the same across standards. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaComplianceSecurityControlId>?>?
  complianceSecurityControlIds,

  /// The result of a security check. This field is only used for findings generated from controls. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaComplianceStatus>?>?
  complianceStatuses,

  /// The likelihood that a finding accurately identifies the behavior or issue that it was intended to identify. `Confidence` is scored on a 0–100 basis using a ratio scale. A value of `0` means 0 percent confidence, and a value of `100` means 100 percent confidence. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaConfidence>?>? confidences,

  /// A timestamp that indicates when this finding record was created. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaCreatedAt>?>? createdAts,

  /// The level of importance that is assigned to the resources that are associated with a finding. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaCriticality>?>? criticalities,

  /// A finding's description. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaDescription>?>? descriptions,

  /// A timestamp that indicates when the potential security issue captured by a finding was first observed by the security findings product. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaFirstObservedAt>?>?
  firstObservedAts,

  /// The identifier for the solution-specific component that generated a finding. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaGeneratorId>?>? generatorIds,

  /// The product-specific identifier for a finding. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaId>?>? ids,

  /// A timestamp that indicates when the potential security issue captured by a finding was most recently observed by the security findings product. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaLastObservedAt>?>?
  lastObservedAts,

  /// The text of a user-defined note that's added to a finding. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaNoteText>?>? noteTexts,

  /// The timestamp of when the note was updated. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaNoteUpdatedAt>?>?
  noteUpdatedAts,

  /// The principal that created a note. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaNoteUpdatedBy>?>?
  noteUpdatedBies,

  /// ARN for a third-party product that generated a finding in Security Hub. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaProductArn>?>? productArns,

  /// Provides the name of the product that generated the finding. For control-based findings, the product name is Security Hub. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaProductName>?>? productNames,

  /// Provides the current state of a finding. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaRecordState>?>? recordStates,

  /// The product-generated identifier for a related finding.  Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaRelatedFindingsId>?>?
  relatedFindingsIds,

  /// The ARN for the product that generated a related finding. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaRelatedFindingsProductArn>?>?
  relatedFindingsProductArns,

  /// ARN of the application that is related to a finding. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaResourceApplicationArn>?>?
  resourceApplicationArns,

  /// The name of the application that is related to a finding. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaResourceApplicationName>?>?
  resourceApplicationNames,

  /// Custom fields and values about the resource that a finding pertains to. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaResourceDetailsOther>?>?
  resourceDetailsOthers,

  /// Identifier for the given resource type. For AWS resources that are identified by ARNs, this is the ARN. For AWS resources that lack ARNs, this is the identifier as defined by the AWS service that created the resource. For non-AWS resources, this is a unique identifier that is associated with the resource. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaResourceId>?>? resourceIds,

  /// The partition in which the resource that the finding pertains to is located. A partition is a group of AWS Regions. Each AWS account is scoped to one partition. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaResourcePartition>?>?
  resourcePartitions,

  /// The AWS Region where the resource that a finding pertains to is located. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaResourceRegion>?>?
  resourceRegions,

  /// A list of AWS tags associated with a resource at the time the finding was processed. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaResourceTag>?>? resourceTags,

  /// The type of resource that the finding pertains to. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaResourceType>?>? resourceTypes,

  /// The severity value of the finding. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaSeverityLabel>?>?
  severityLabels,

  /// Provides a URL that links to a page about the current finding in the finding product. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaSourceUrl>?>? sourceUrls,

  /// A finding's title. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaTitle>?>? titles,

  /// One or more finding types in the format of namespace/category/classifier that classify a finding. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaType>?>? types,

  /// A timestamp that indicates when the finding record was most recently updated. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaUpdatedAt>?>? updatedAts,

  /// A list of user-defined name and value string pairs added to a finding. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaUserDefinedField>?>?
  userDefinedFields,

  /// Provides the veracity of a finding. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaVerificationState>?>?
  verificationStates,

  /// Provides information about the status of the investigation into a finding. Documented below.
  final pulumi.Input<List<AutomationRuleCriteriaWorkflowStatus>?>?
  workflowStatuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaAwsAccountId>,
            List<Map<String, dynamic>>
          >(
            awsAccountIds,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaAwsAccountId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'awsAccountNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaAwsAccountName>,
            List<Map<String, dynamic>>
          >(
            awsAccountNames,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaAwsAccountName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'companyNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaCompanyName>,
            List<Map<String, dynamic>>
          >(
            companyNames,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaCompanyName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'complianceAssociatedStandardsIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaComplianceAssociatedStandardsId>,
            List<Map<String, dynamic>>
          >(
            complianceAssociatedStandardsIds,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaComplianceAssociatedStandardsId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'complianceSecurityControlIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaComplianceSecurityControlId>,
            List<Map<String, dynamic>>
          >(
            complianceSecurityControlIds,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaComplianceSecurityControlId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'complianceStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaComplianceStatus>,
            List<Map<String, dynamic>>
          >(
            complianceStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaComplianceStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'confidences':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaConfidence>,
            List<Map<String, dynamic>>
          >(
            confidences,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaConfidence,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaCreatedAt>,
            List<Map<String, dynamic>>
          >(
            createdAts,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaCreatedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'criticalities':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaCriticality>,
            List<Map<String, dynamic>>
          >(
            criticalities,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaCriticality,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'descriptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaDescription>,
            List<Map<String, dynamic>>
          >(
            descriptions,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaDescription,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'firstObservedAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaFirstObservedAt>,
            List<Map<String, dynamic>>
          >(
            firstObservedAts,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaFirstObservedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'generatorIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaGeneratorId>,
            List<Map<String, dynamic>>
          >(
            generatorIds,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaGeneratorId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ids':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaId>,
            List<Map<String, dynamic>>
          >(
            ids,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastObservedAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaLastObservedAt>,
            List<Map<String, dynamic>>
          >(
            lastObservedAts,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaLastObservedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'noteTexts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaNoteText>,
            List<Map<String, dynamic>>
          >(
            noteTexts,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaNoteText,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'noteUpdatedAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaNoteUpdatedAt>,
            List<Map<String, dynamic>>
          >(
            noteUpdatedAts,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaNoteUpdatedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'noteUpdatedBies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaNoteUpdatedBy>,
            List<Map<String, dynamic>>
          >(
            noteUpdatedBies,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaNoteUpdatedBy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'productArns':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaProductArn>,
            List<Map<String, dynamic>>
          >(
            productArns,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaProductArn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'productNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaProductName>,
            List<Map<String, dynamic>>
          >(
            productNames,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaProductName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recordStates':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaRecordState>,
            List<Map<String, dynamic>>
          >(
            recordStates,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaRecordState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'relatedFindingsIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaRelatedFindingsId>,
            List<Map<String, dynamic>>
          >(
            relatedFindingsIds,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaRelatedFindingsId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'relatedFindingsProductArns':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaRelatedFindingsProductArn>,
            List<Map<String, dynamic>>
          >(
            relatedFindingsProductArns,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaRelatedFindingsProductArn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceApplicationArns':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaResourceApplicationArn>,
            List<Map<String, dynamic>>
          >(
            resourceApplicationArns,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaResourceApplicationArn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceApplicationNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaResourceApplicationName>,
            List<Map<String, dynamic>>
          >(
            resourceApplicationNames,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaResourceApplicationName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceDetailsOthers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaResourceDetailsOther>,
            List<Map<String, dynamic>>
          >(
            resourceDetailsOthers,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaResourceDetailsOther,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaResourceId>,
            List<Map<String, dynamic>>
          >(
            resourceIds,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaResourceId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourcePartitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaResourcePartition>,
            List<Map<String, dynamic>>
          >(
            resourcePartitions,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaResourcePartition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceRegions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaResourceRegion>,
            List<Map<String, dynamic>>
          >(
            resourceRegions,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaResourceRegion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaResourceTag>,
            List<Map<String, dynamic>>
          >(
            resourceTags,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaResourceTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaResourceType>,
            List<Map<String, dynamic>>
          >(
            resourceTypes,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaResourceType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'severityLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaSeverityLabel>,
            List<Map<String, dynamic>>
          >(
            severityLabels,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaSeverityLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceUrls':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaSourceUrl>,
            List<Map<String, dynamic>>
          >(
            sourceUrls,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaSourceUrl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'titles':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaTitle>,
            List<Map<String, dynamic>>
          >(
            titles,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaTitle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'types':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaType>,
            List<Map<String, dynamic>>
          >(
            types,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedAts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaUpdatedAt>,
            List<Map<String, dynamic>>
          >(
            updatedAts,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaUpdatedAt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'userDefinedFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaUserDefinedField>,
            List<Map<String, dynamic>>
          >(
            userDefinedFields,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaUserDefinedField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'verificationStates':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaVerificationState>,
            List<Map<String, dynamic>>
          >(
            verificationStates,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaVerificationState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workflowStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleCriteriaWorkflowStatus>,
            List<Map<String, dynamic>>
          >(
            workflowStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleCriteriaWorkflowStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountIds: pulumi.decodeOptionalInput(
        map['awsAccountIds'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaAwsAccountId.fromMap,
        ),
      ),
      awsAccountNames: pulumi.decodeOptionalInput(
        map['awsAccountNames'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaAwsAccountName.fromMap,
        ),
      ),
      companyNames: pulumi.decodeOptionalInput(
        map['companyNames'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaCompanyName.fromMap,
        ),
      ),
      complianceAssociatedStandardsIds: pulumi.decodeOptionalInput(
        map['complianceAssociatedStandardsIds'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaComplianceAssociatedStandardsId.fromMap,
        ),
      ),
      complianceSecurityControlIds: pulumi.decodeOptionalInput(
        map['complianceSecurityControlIds'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaComplianceSecurityControlId.fromMap,
        ),
      ),
      complianceStatuses: pulumi.decodeOptionalInput(
        map['complianceStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaComplianceStatus.fromMap,
        ),
      ),
      confidences: pulumi.decodeOptionalInput(
        map['confidences'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaConfidence.fromMap,
        ),
      ),
      createdAts: pulumi.decodeOptionalInput(
        map['createdAts'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaCreatedAt.fromMap,
        ),
      ),
      criticalities: pulumi.decodeOptionalInput(
        map['criticalities'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaCriticality.fromMap,
        ),
      ),
      descriptions: pulumi.decodeOptionalInput(
        map['descriptions'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaDescription.fromMap,
        ),
      ),
      firstObservedAts: pulumi.decodeOptionalInput(
        map['firstObservedAts'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaFirstObservedAt.fromMap,
        ),
      ),
      generatorIds: pulumi.decodeOptionalInput(
        map['generatorIds'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaGeneratorId.fromMap,
        ),
      ),
      ids: pulumi.decodeOptionalInput(
        map['ids'],
        (value) =>
            pulumi.decodeObjectList(value, AutomationRuleCriteriaId.fromMap),
      ),
      lastObservedAts: pulumi.decodeOptionalInput(
        map['lastObservedAts'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaLastObservedAt.fromMap,
        ),
      ),
      noteTexts: pulumi.decodeOptionalInput(
        map['noteTexts'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaNoteText.fromMap,
        ),
      ),
      noteUpdatedAts: pulumi.decodeOptionalInput(
        map['noteUpdatedAts'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaNoteUpdatedAt.fromMap,
        ),
      ),
      noteUpdatedBies: pulumi.decodeOptionalInput(
        map['noteUpdatedBies'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaNoteUpdatedBy.fromMap,
        ),
      ),
      productArns: pulumi.decodeOptionalInput(
        map['productArns'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaProductArn.fromMap,
        ),
      ),
      productNames: pulumi.decodeOptionalInput(
        map['productNames'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaProductName.fromMap,
        ),
      ),
      recordStates: pulumi.decodeOptionalInput(
        map['recordStates'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaRecordState.fromMap,
        ),
      ),
      relatedFindingsIds: pulumi.decodeOptionalInput(
        map['relatedFindingsIds'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaRelatedFindingsId.fromMap,
        ),
      ),
      relatedFindingsProductArns: pulumi.decodeOptionalInput(
        map['relatedFindingsProductArns'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaRelatedFindingsProductArn.fromMap,
        ),
      ),
      resourceApplicationArns: pulumi.decodeOptionalInput(
        map['resourceApplicationArns'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaResourceApplicationArn.fromMap,
        ),
      ),
      resourceApplicationNames: pulumi.decodeOptionalInput(
        map['resourceApplicationNames'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaResourceApplicationName.fromMap,
        ),
      ),
      resourceDetailsOthers: pulumi.decodeOptionalInput(
        map['resourceDetailsOthers'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaResourceDetailsOther.fromMap,
        ),
      ),
      resourceIds: pulumi.decodeOptionalInput(
        map['resourceIds'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaResourceId.fromMap,
        ),
      ),
      resourcePartitions: pulumi.decodeOptionalInput(
        map['resourcePartitions'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaResourcePartition.fromMap,
        ),
      ),
      resourceRegions: pulumi.decodeOptionalInput(
        map['resourceRegions'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaResourceRegion.fromMap,
        ),
      ),
      resourceTags: pulumi.decodeOptionalInput(
        map['resourceTags'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaResourceTag.fromMap,
        ),
      ),
      resourceTypes: pulumi.decodeOptionalInput(
        map['resourceTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaResourceType.fromMap,
        ),
      ),
      severityLabels: pulumi.decodeOptionalInput(
        map['severityLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaSeverityLabel.fromMap,
        ),
      ),
      sourceUrls: pulumi.decodeOptionalInput(
        map['sourceUrls'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaSourceUrl.fromMap,
        ),
      ),
      titles: pulumi.decodeOptionalInput(
        map['titles'],
        (value) =>
            pulumi.decodeObjectList(value, AutomationRuleCriteriaTitle.fromMap),
      ),
      types: pulumi.decodeOptionalInput(
        map['types'],
        (value) =>
            pulumi.decodeObjectList(value, AutomationRuleCriteriaType.fromMap),
      ),
      updatedAts: pulumi.decodeOptionalInput(
        map['updatedAts'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaUpdatedAt.fromMap,
        ),
      ),
      userDefinedFields: pulumi.decodeOptionalInput(
        map['userDefinedFields'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaUserDefinedField.fromMap,
        ),
      ),
      verificationStates: pulumi.decodeOptionalInput(
        map['verificationStates'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaVerificationState.fromMap,
        ),
      ),
      workflowStatuses: pulumi.decodeOptionalInput(
        map['workflowStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          AutomationRuleCriteriaWorkflowStatus.fromMap,
        ),
      ),
    );
  }
}
