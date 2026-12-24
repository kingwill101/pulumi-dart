// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_assessment_metadata_partner_data_response.dart';
import 'security_assessment_metadata_properties_response_response_publish_dates.dart';

/// Result data returned by getAssessmentMetadataInSubscription.
class const GetAssessmentMetadataInSubscriptionResult({
  /// BuiltIn if the assessment based on built-in Azure Policy definition, Custom if the assessment based on custom Azure Policy definition
  final String? assessmentType,

  /// The Azure API version of the resource.
  final String? azureApiVersion,
  final List<String>? categories,

  /// Human readable description of the assessment
  final String? description,

  /// User friendly display name of the assessment
  final String? displayName,

  /// Resource Id
  final String? id,

  /// The implementation effort required to remediate this assessment
  final String? implementationEffort,

  /// Resource name
  final String? name,

  /// Describes the partner that created the assessment
  final SecurityAssessmentMetadataPartnerDataResponse? partnerData,
  final String? plannedDeprecationDate,

  /// Azure resource ID of the policy definition that turns this assessment calculation on
  final String? policyDefinitionId,

  /// True if this assessment is in preview release status
  final bool? preview,
  final SecurityAssessmentMetadataPropertiesResponseResponsePublishDates?
  publishDates,

  /// Human readable description of what you should do to mitigate this security issue
  final String? remediationDescription,

  /// The severity level of the assessment
  final String? severity,
  final List<String>? tactics,
  final List<String>? techniques,
  final List<String>? threats,

  /// Resource type
  final String? type,

  /// The user impact of the assessment
  final String? userImpact,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentType': ?assessmentType,
      'azureApiVersion': ?azureApiVersion,
      'categories': ?categories,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'implementationEffort': ?implementationEffort,
      'name': ?name,
      'partnerData': ?partnerData?.toMap(),
      'plannedDeprecationDate': ?plannedDeprecationDate,
      'policyDefinitionId': ?policyDefinitionId,
      'preview': ?preview,
      'publishDates': ?publishDates?.toMap(),
      'remediationDescription': ?remediationDescription,
      'severity': ?severity,
      'tactics': ?tactics,
      'techniques': ?techniques,
      'threats': ?threats,
      'type': ?type,
      'userImpact': ?userImpact,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentType: pulumi.decodeOptional(
        map['assessmentType'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      categories: pulumi.decodeOptional(
        map['categories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      implementationEffort: pulumi.decodeOptional(
        map['implementationEffort'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnerData: pulumi.decodeNullableObject(
        map['partnerData'],
        SecurityAssessmentMetadataPartnerDataResponse.fromMap,
      ),
      plannedDeprecationDate: pulumi.decodeOptional(
        map['plannedDeprecationDate'],
        pulumi.decodeString,
      ),
      policyDefinitionId: pulumi.decodeOptional(
        map['policyDefinitionId'],
        pulumi.decodeString,
      ),
      preview: pulumi.decodeOptional(map['preview'], pulumi.decodeBool),
      publishDates: pulumi.decodeNullableObject(
        map['publishDates'],
        SecurityAssessmentMetadataPropertiesResponseResponsePublishDates
            .fromMap,
      ),
      remediationDescription: pulumi.decodeOptional(
        map['remediationDescription'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeOptional(map['severity'], pulumi.decodeString),
      tactics: pulumi.decodeOptional(
        map['tactics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      techniques: pulumi.decodeOptional(
        map['techniques'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      threats: pulumi.decodeOptional(
        map['threats'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userImpact: pulumi.decodeOptional(map['userImpact'], pulumi.decodeString),
    );
  }
}
