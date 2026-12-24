// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cvssattack_complexity_containeranalysis_v1alpha1.dart';
import 'cvssattack_vector_containeranalysis_v1alpha1.dart';
import 'cvssauthentication_containeranalysis_v1alpha1.dart';
import 'cvssavailability_impact_containeranalysis_v1alpha1.dart';
import 'cvssconfidentiality_impact_containeranalysis_v1alpha1.dart';
import 'cvssintegrity_impact_containeranalysis_v1alpha1.dart';
import 'cvssprivileges_required_containeranalysis_v1alpha1.dart';
import 'cvssscope_containeranalysis_v1alpha1.dart';
import 'cvssuser_interaction_containeranalysis_v1alpha1.dart';

/// Common Vulnerability Scoring System. This message is compatible with CVSS v2 and v3. For CVSS v2 details, see https://www.first.org/cvss/v2/guide CVSS v2 calculator: https://nvd.nist.gov/vuln-metrics/cvss/v2-calculator For CVSS v3 details, see https://www.first.org/cvss/specification-document CVSS v3 calculator: https://nvd.nist.gov/vuln-metrics/cvss/v3-calculator
class const CVSSContaineranalysisV1alpha1({
  /// Defined in CVSS v3, CVSS v2
  final pulumi.Input<CVSSAttackComplexityContaineranalysisV1alpha1?>?
  attackComplexity,

  /// Base Metrics Represents the intrinsic characteristics of a vulnerability that are constant over time and across user environments. Defined in CVSS v3, CVSS v2
  final pulumi.Input<CVSSAttackVectorContaineranalysisV1alpha1?>? attackVector,

  /// Defined in CVSS v2
  final pulumi.Input<CVSSAuthenticationContaineranalysisV1alpha1?>?
  authentication,

  /// Defined in CVSS v3, CVSS v2
  final pulumi.Input<CVSSAvailabilityImpactContaineranalysisV1alpha1?>?
  availabilityImpact,

  /// The base score is a function of the base metric scores.
  final pulumi.Input<double?>? baseScore,

  /// Defined in CVSS v3, CVSS v2
  final pulumi.Input<CVSSConfidentialityImpactContaineranalysisV1alpha1?>?
  confidentialityImpact,
  final pulumi.Input<double?>? exploitabilityScore,
  final pulumi.Input<double?>? impactScore,

  /// Defined in CVSS v3, CVSS v2
  final pulumi.Input<CVSSIntegrityImpactContaineranalysisV1alpha1?>?
  integrityImpact,

  /// Defined in CVSS v3
  final pulumi.Input<CVSSPrivilegesRequiredContaineranalysisV1alpha1?>?
  privilegesRequired,

  /// Defined in CVSS v3
  final pulumi.Input<CVSSScopeContaineranalysisV1alpha1?>? scope,

  /// Defined in CVSS v3
  final pulumi.Input<CVSSUserInteractionContaineranalysisV1alpha1?>?
  userInteraction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attackComplexity':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSAttackComplexityContaineranalysisV1alpha1,
            String
          >(attackComplexity, (value) => value.wireValue),
      'attackVector':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSAttackVectorContaineranalysisV1alpha1,
            String
          >(attackVector, (value) => value.wireValue),
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSAuthenticationContaineranalysisV1alpha1,
            String
          >(authentication, (value) => value.wireValue),
      'availabilityImpact':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSAvailabilityImpactContaineranalysisV1alpha1,
            String
          >(availabilityImpact, (value) => value.wireValue),
      'baseScore': ?baseScore,
      'confidentialityImpact':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSConfidentialityImpactContaineranalysisV1alpha1,
            String
          >(confidentialityImpact, (value) => value.wireValue),
      'exploitabilityScore': ?exploitabilityScore,
      'impactScore': ?impactScore,
      'integrityImpact':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSIntegrityImpactContaineranalysisV1alpha1,
            String
          >(integrityImpact, (value) => value.wireValue),
      'privilegesRequired':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSPrivilegesRequiredContaineranalysisV1alpha1,
            String
          >(privilegesRequired, (value) => value.wireValue),
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSScopeContaineranalysisV1alpha1,
            String
          >(scope, (value) => value.wireValue),
      'userInteraction':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSUserInteractionContaineranalysisV1alpha1,
            String
          >(userInteraction, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attackComplexity: pulumi.decodeEnumOptionalInput(
        map['attackComplexity'],
        CVSSAttackComplexityContaineranalysisV1alpha1.fromValue,
      ),
      attackVector: pulumi.decodeEnumOptionalInput(
        map['attackVector'],
        CVSSAttackVectorContaineranalysisV1alpha1.fromValue,
      ),
      authentication: pulumi.decodeEnumOptionalInput(
        map['authentication'],
        CVSSAuthenticationContaineranalysisV1alpha1.fromValue,
      ),
      availabilityImpact: pulumi.decodeEnumOptionalInput(
        map['availabilityImpact'],
        CVSSAvailabilityImpactContaineranalysisV1alpha1.fromValue,
      ),
      baseScore: pulumi.decodeOptionalInput(
        map['baseScore'],
        pulumi.decodeNumber,
      ),
      confidentialityImpact: pulumi.decodeEnumOptionalInput(
        map['confidentialityImpact'],
        CVSSConfidentialityImpactContaineranalysisV1alpha1.fromValue,
      ),
      exploitabilityScore: pulumi.decodeOptionalInput(
        map['exploitabilityScore'],
        pulumi.decodeNumber,
      ),
      impactScore: pulumi.decodeOptionalInput(
        map['impactScore'],
        pulumi.decodeNumber,
      ),
      integrityImpact: pulumi.decodeEnumOptionalInput(
        map['integrityImpact'],
        CVSSIntegrityImpactContaineranalysisV1alpha1.fromValue,
      ),
      privilegesRequired: pulumi.decodeEnumOptionalInput(
        map['privilegesRequired'],
        CVSSPrivilegesRequiredContaineranalysisV1alpha1.fromValue,
      ),
      scope: pulumi.decodeEnumOptionalInput(
        map['scope'],
        CVSSScopeContaineranalysisV1alpha1.fromValue,
      ),
      userInteraction: pulumi.decodeEnumOptionalInput(
        map['userInteraction'],
        CVSSUserInteractionContaineranalysisV1alpha1.fromValue,
      ),
    );
  }
}
