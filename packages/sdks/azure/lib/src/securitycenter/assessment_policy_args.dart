// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_assessment_policy_assessment_policy_args_doc}
/// The set of arguments for AssessmentPolicy.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_assessment_policy_assessment_policy_args_doc}
class const AssessmentPolicyArgs({
  /// A list of the categories of resource that is at risk when the Security Center Assessment is unhealthy. Possible values are `Unknown`, `Compute`, `Data`, `IdentityAndAccess`, `IoT` and `Networking`.
  final pulumi.Input<List<String>?>? categories,

  /// The description of the Security Center Assessment.
  required final pulumi.Input<String> description,

  /// The user-friendly display name of the Security Center Assessment.
  required final pulumi.Input<String> displayName,

  /// The implementation effort which is used to remediate the Security Center Assessment. Possible values are `Low`, `Moderate` and `High`.
  final pulumi.Input<String?>? implementationEffort,

  /// The description which is used to mitigate the security issue.
  final pulumi.Input<String?>? remediationDescription,

  /// The severity level of the Security Center Assessment. Possible values are `Low`, `Medium` and `High`. Defaults to `Medium`.
  final pulumi.Input<String?>? severity,

  /// A list of the threat impacts for the Security Center Assessment. Possible values are `AccountBreach`, `DataExfiltration`, `DataSpillage`, `DenialOfService`, `ElevationOfPrivilege`, `MaliciousInsider`, `MissingCoverage` and `ThreatResistance`.
  final pulumi.Input<List<String>?>? threats,

  /// The user impact of the Security Center Assessment. Possible values are `Low`, `Moderate` and `High`.
  final pulumi.Input<String?>? userImpact,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categories': ?categories,
      'description': description,
      'displayName': displayName,
      'implementationEffort': ?implementationEffort,
      'remediationDescription': ?remediationDescription,
      'severity': ?severity,
      'threats': ?threats,
      'userImpact': ?userImpact,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeOptionalInput(
        map['categories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      implementationEffort: pulumi.decodeOptionalInput(
        map['implementationEffort'],
        pulumi.decodeString,
      ),
      remediationDescription: pulumi.decodeOptionalInput(
        map['remediationDescription'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
      threats: pulumi.decodeOptionalInput(
        map['threats'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userImpact: pulumi.decodeOptionalInput(
        map['userImpact'],
        pulumi.decodeString,
      ),
    );
  }
}
