// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_assessment_metadata_partner_data.dart';

/// Describes properties of an assessment metadata.
class const SecurityAssessmentMetadataProperties({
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

  /// True if this assessment is in preview release status
  final pulumi.Input<bool?>? preview,

  /// Human readable description of what you should do to mitigate this security issue
  final pulumi.Input<String?>? remediationDescription,

  /// The severity level of the assessment
  required final pulumi.Input<dynamic> severity,
  final pulumi.Input<List<dynamic>?>? threats,

  /// The user impact of the assessment
  final pulumi.Input<dynamic>? userImpact,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'preview': ?preview,
      'remediationDescription': ?remediationDescription,
      'severity': severity,
      'threats': ?threats,
      'userImpact': ?userImpact,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      preview: pulumi.decodeOptionalInput(map['preview'], pulumi.decodeBool),
      remediationDescription: pulumi.decodeOptionalInput(
        map['remediationDescription'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeInput(map['severity'], (value) => value),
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
