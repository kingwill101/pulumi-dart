// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Common Vulnerability Scoring System. This message is compatible with CVSS v2 and v3. For CVSS v2 details, see https://www.first.org/cvss/v2/guide CVSS v2 calculator: https://nvd.nist.gov/vuln-metrics/cvss/v2-calculator For CVSS v3 details, see https://www.first.org/cvss/specification-document CVSS v3 calculator: https://nvd.nist.gov/vuln-metrics/cvss/v3-calculator
class const CVSSResponseContaineranalysisV1alpha1({
  /// Defined in CVSS v3, CVSS v2
  required final pulumi.Input<String> attackComplexity,

  /// Base Metrics Represents the intrinsic characteristics of a vulnerability that are constant over time and across user environments. Defined in CVSS v3, CVSS v2
  required final pulumi.Input<String> attackVector,

  /// Defined in CVSS v2
  required final pulumi.Input<String> authentication,

  /// Defined in CVSS v3, CVSS v2
  required final pulumi.Input<String> availabilityImpact,

  /// The base score is a function of the base metric scores.
  required final pulumi.Input<double> baseScore,

  /// Defined in CVSS v3, CVSS v2
  required final pulumi.Input<String> confidentialityImpact,
  required final pulumi.Input<double> exploitabilityScore,
  required final pulumi.Input<double> impactScore,

  /// Defined in CVSS v3, CVSS v2
  required final pulumi.Input<String> integrityImpact,

  /// Defined in CVSS v3
  required final pulumi.Input<String> privilegesRequired,

  /// Defined in CVSS v3
  required final pulumi.Input<String> scope,

  /// Defined in CVSS v3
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
