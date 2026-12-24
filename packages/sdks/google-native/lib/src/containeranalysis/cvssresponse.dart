// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Common Vulnerability Scoring System. For details, see https://www.first.org/cvss/specification-document This is a message we will try to use for storing various versions of CVSS rather than making a separate proto for storing a specific version.
class const CVSSResponse({
  required final pulumi.Input<String> attackComplexity,

  /// Base Metrics Represents the intrinsic characteristics of a vulnerability that are constant over time and across user environments.
  required final pulumi.Input<String> attackVector,
  required final pulumi.Input<String> authentication,
  required final pulumi.Input<String> availabilityImpact,

  /// The base score is a function of the base metric scores.
  required final pulumi.Input<double> baseScore,
  required final pulumi.Input<String> confidentialityImpact,
  required final pulumi.Input<double> exploitabilityScore,
  required final pulumi.Input<double> impactScore,
  required final pulumi.Input<String> integrityImpact,
  required final pulumi.Input<String> privilegesRequired,
  required final pulumi.Input<String> scope,
  required final pulumi.Input<String> userInteraction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attackComplexity': attackComplexity,
      'attackVector': attackVector,
      'authentication': authentication,
      'availabilityImpact': availabilityImpact,
      'baseScore': baseScore,
      'confidentialityImpact': confidentialityImpact,
      'exploitabilityScore': exploitabilityScore,
      'impactScore': impactScore,
      'integrityImpact': integrityImpact,
      'privilegesRequired': privilegesRequired,
      'scope': scope,
      'userInteraction': userInteraction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attackComplexity: pulumi.decodeInput(
        map['attackComplexity'],
        pulumi.decodeString,
      ),
      attackVector: pulumi.decodeInput(
        map['attackVector'],
        pulumi.decodeString,
      ),
      authentication: pulumi.decodeInput(
        map['authentication'],
        pulumi.decodeString,
      ),
      availabilityImpact: pulumi.decodeInput(
        map['availabilityImpact'],
        pulumi.decodeString,
      ),
      baseScore: pulumi.decodeInput(map['baseScore'], pulumi.decodeNumber),
      confidentialityImpact: pulumi.decodeInput(
        map['confidentialityImpact'],
        pulumi.decodeString,
      ),
      exploitabilityScore: pulumi.decodeInput(
        map['exploitabilityScore'],
        pulumi.decodeNumber,
      ),
      impactScore: pulumi.decodeInput(map['impactScore'], pulumi.decodeNumber),
      integrityImpact: pulumi.decodeInput(
        map['integrityImpact'],
        pulumi.decodeString,
      ),
      privilegesRequired: pulumi.decodeInput(
        map['privilegesRequired'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      userInteraction: pulumi.decodeInput(
        map['userInteraction'],
        pulumi.decodeString,
      ),
    );
  }
}
