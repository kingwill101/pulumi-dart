// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_assessment_metadata_partner_data.dart';
import 'security_assessment_metadata_properties_response_publish_dates.dart';

/// {@template pulumi_security_assessment_metadata_in_subscription_args_doc}
/// The set of arguments for AssessmentMetadataInSubscription.
/// {@endtemplate}
/// {@macro pulumi_security_assessment_metadata_in_subscription_args_doc}
class const AssessmentMetadataInSubscriptionArgs({
  /// The Assessment Key - Unique key for the assessment type
  final pulumi.Input<String?>? assessmentMetadataName,

  /// BuiltIn if the assessment based on built-in Azure Policy definition, Custom if the assessment based on custom Azure Policy definition
  required final pulumi.Input<dynamic> assessmentType,
  final pulumi.Input<List<dynamic>?>? categories,

  /// Human readable description of the assessment
  final pulumi.Input<String?>? description,

  /// User friendly display name of the assessment
  required final pulumi.Input<String> displayName,

  /// The implementation effort required to remediate this assessment
  final pulumi.Input<dynamic>? implementationEffort,

  /// Describes the partner that created the assessment
  final pulumi.Input<SecurityAssessmentMetadataPartnerData?>? partnerData,
  final pulumi.Input<String?>? plannedDeprecationDate,

  /// True if this assessment is in preview release status
  final pulumi.Input<bool?>? preview,
  final pulumi.Input<SecurityAssessmentMetadataPropertiesResponsePublishDates?>?
  publishDates,

  /// Human readable description of what you should do to mitigate this security issue
  final pulumi.Input<String?>? remediationDescription,

  /// The severity level of the assessment
  required final pulumi.Input<dynamic> severity,
  final pulumi.Input<List<dynamic>?>? tactics,
  final pulumi.Input<List<dynamic>?>? techniques,
  final pulumi.Input<List<dynamic>?>? threats,

  /// The user impact of the assessment
  final pulumi.Input<dynamic>? userImpact,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentMetadataName': ?assessmentMetadataName,
      'assessmentType': assessmentType,
      'categories': ?categories,
      'description': ?description,
      'displayName': displayName,
      'implementationEffort': ?implementationEffort,
      'partnerData':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityAssessmentMetadataPartnerData,
            Map<String, dynamic>
          >(partnerData, (value) => value.toMap()),
      'plannedDeprecationDate': ?plannedDeprecationDate,
      'preview': ?preview,
      'publishDates':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityAssessmentMetadataPropertiesResponsePublishDates,
            Map<String, dynamic>
          >(publishDates, (value) => value.toMap()),
      'remediationDescription': ?remediationDescription,
      'severity': severity,
      'tactics': ?tactics,
      'techniques': ?techniques,
      'threats': ?threats,
      'userImpact': ?userImpact,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentMetadataName: pulumi.decodeOptionalInput(
        map['assessmentMetadataName'],
        pulumi.decodeString,
      ),
      assessmentType: pulumi.decodeInput(
        map['assessmentType'],
        (value) => value,
      ),
      categories: pulumi.decodeOptionalInput(
        map['categories'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      implementationEffort: pulumi.decodeOptionalInput(
        map['implementationEffort'],
        (value) => value,
      ),
      partnerData: pulumi.decodeOptionalObjectInput(
        map['partnerData'],
        SecurityAssessmentMetadataPartnerData.fromMap,
      ),
      plannedDeprecationDate: pulumi.decodeOptionalInput(
        map['plannedDeprecationDate'],
        pulumi.decodeString,
      ),
      preview: pulumi.decodeOptionalInput(map['preview'], pulumi.decodeBool),
      publishDates: pulumi.decodeOptionalObjectInput(
        map['publishDates'],
        SecurityAssessmentMetadataPropertiesResponsePublishDates.fromMap,
      ),
      remediationDescription: pulumi.decodeOptionalInput(
        map['remediationDescription'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeInput(map['severity'], (value) => value),
      tactics: pulumi.decodeOptionalInput(
        map['tactics'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      techniques: pulumi.decodeOptionalInput(
        map['techniques'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      threats: pulumi.decodeOptionalInput(
        map['threats'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      userImpact: pulumi.decodeOptionalInput(
        map['userImpact'],
        (value) => value,
      ),
    );
  }
}
