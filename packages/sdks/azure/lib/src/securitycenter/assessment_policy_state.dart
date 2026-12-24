// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AssessmentPolicy resources.
class const AssessmentPolicyState({
  /// A list of the categories of resource that is at risk when the Security Center Assessment is unhealthy. Possible values are `Unknown`, `Compute`, `Data`, `IdentityAndAccess`, `IoT` and `Networking`.
  final pulumi.Input<List<String>?>? categories,

  /// The description of the Security Center Assessment.
  final pulumi.Input<String?>? description,

  /// The user-friendly display name of the Security Center Assessment.
  final pulumi.Input<String?>? displayName,

  /// The implementation effort which is used to remediate the Security Center Assessment. Possible values are `Low`, `Moderate` and `High`.
  final pulumi.Input<String?>? implementationEffort,

  /// The GUID as the name of the Security Center Assessment Policy.
  final pulumi.Input<String?>? name,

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
      'description': ?description,
      'displayName': ?displayName,
      'implementationEffort': ?implementationEffort,
      'name': ?name,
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
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      implementationEffort: pulumi.decodeOptionalInput(
        map['implementationEffort'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
