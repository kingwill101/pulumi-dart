// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_assessments_metadata_subscription_args_doc}
/// The set of arguments for AssessmentsMetadataSubscription.
/// {@endtemplate}
/// {@macro pulumi_security_assessments_metadata_subscription_args_doc}
class const AssessmentsMetadataSubscriptionArgs({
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
      'assessmentMetadataName': ?assessmentMetadataName,
      'assessmentType': assessmentType,
      'categories': ?categories,
      'description': ?description,
      'displayName': displayName,
      'implementationEffort': ?implementationEffort,
      'preview': ?preview,
      'remediationDescription': ?remediationDescription,
      'severity': severity,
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
