// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cvssattack_complexity_containeranalysis_v1beta1.dart';
import 'cvssattack_vector_containeranalysis_v1beta1.dart';
import 'cvssauthentication_containeranalysis_v1beta1.dart';
import 'cvssavailability_impact_containeranalysis_v1beta1.dart';
import 'cvssconfidentiality_impact_containeranalysis_v1beta1.dart';
import 'cvssintegrity_impact_containeranalysis_v1beta1.dart';
import 'cvssprivileges_required_containeranalysis_v1beta1.dart';
import 'cvssscope_containeranalysis_v1beta1.dart';
import 'cvssuser_interaction_containeranalysis_v1beta1.dart';

/// Common Vulnerability Scoring System. This message is compatible with CVSS v2 and v3. For CVSS v2 details, see https://www.first.org/cvss/v2/guide CVSS v2 calculator: https://nvd.nist.gov/vuln-metrics/cvss/v2-calculator For CVSS v3 details, see https://www.first.org/cvss/specification-document CVSS v3 calculator: https://nvd.nist.gov/vuln-metrics/cvss/v3-calculator
class const CVSSContaineranalysisV1beta1({
  /// Defined in CVSS v3, CVSS v2
  final pulumi.Input<CVSSAttackComplexityContaineranalysisV1beta1?>?
  attackComplexity,

  /// Base Metrics Represents the intrinsic characteristics of a vulnerability that are constant over time and across user environments. Defined in CVSS v3, CVSS v2
  final pulumi.Input<CVSSAttackVectorContaineranalysisV1beta1?>? attackVector,

  /// Defined in CVSS v2
  final pulumi.Input<CVSSAuthenticationContaineranalysisV1beta1?>?
  authentication,

  /// Defined in CVSS v3, CVSS v2
  final pulumi.Input<CVSSAvailabilityImpactContaineranalysisV1beta1?>?
  availabilityImpact,

  /// The base score is a function of the base metric scores.
  final pulumi.Input<double?>? baseScore,

  /// Defined in CVSS v3, CVSS v2
  final pulumi.Input<CVSSConfidentialityImpactContaineranalysisV1beta1?>?
  confidentialityImpact,
  final pulumi.Input<double?>? exploitabilityScore,
  final pulumi.Input<double?>? impactScore,

  /// Defined in CVSS v3, CVSS v2
  final pulumi.Input<CVSSIntegrityImpactContaineranalysisV1beta1?>?
  integrityImpact,

  /// Defined in CVSS v3
  final pulumi.Input<CVSSPrivilegesRequiredContaineranalysisV1beta1?>?
  privilegesRequired,

  /// Defined in CVSS v3
  final pulumi.Input<CVSSScopeContaineranalysisV1beta1?>? scope,

  /// Defined in CVSS v3
  final pulumi.Input<CVSSUserInteractionContaineranalysisV1beta1?>?
  userInteraction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attackComplexity':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSAttackComplexityContaineranalysisV1beta1,
            String
          >(attackComplexity, (value) => value.wireValue),
      'attackVector':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSAttackVectorContaineranalysisV1beta1,
            String
          >(attackVector, (value) => value.wireValue),
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSAuthenticationContaineranalysisV1beta1,
            String
          >(authentication, (value) => value.wireValue),
      'availabilityImpact':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSAvailabilityImpactContaineranalysisV1beta1,
            String
          >(availabilityImpact, (value) => value.wireValue),
      'baseScore': ?baseScore,
      'confidentialityImpact':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSConfidentialityImpactContaineranalysisV1beta1,
            String
          >(confidentialityImpact, (value) => value.wireValue),
      'exploitabilityScore': ?exploitabilityScore,
      'impactScore': ?impactScore,
      'integrityImpact':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSIntegrityImpactContaineranalysisV1beta1,
            String
          >(integrityImpact, (value) => value.wireValue),
      'privilegesRequired':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSPrivilegesRequiredContaineranalysisV1beta1,
            String
          >(privilegesRequired, (value) => value.wireValue),
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSScopeContaineranalysisV1beta1,
            String
          >(scope, (value) => value.wireValue),
      'userInteraction':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSUserInteractionContaineranalysisV1beta1,
            String
          >(userInteraction, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attackComplexity: pulumi.decodeEnumOptionalInput(
        map['attackComplexity'],
        CVSSAttackComplexityContaineranalysisV1beta1.fromValue,
      ),
      attackVector: pulumi.decodeEnumOptionalInput(
        map['attackVector'],
        CVSSAttackVectorContaineranalysisV1beta1.fromValue,
      ),
      authentication: pulumi.decodeEnumOptionalInput(
        map['authentication'],
        CVSSAuthenticationContaineranalysisV1beta1.fromValue,
      ),
      availabilityImpact: pulumi.decodeEnumOptionalInput(
        map['availabilityImpact'],
        CVSSAvailabilityImpactContaineranalysisV1beta1.fromValue,
      ),
      baseScore: pulumi.decodeOptionalInput(
        map['baseScore'],
        pulumi.decodeNumber,
      ),
      confidentialityImpact: pulumi.decodeEnumOptionalInput(
        map['confidentialityImpact'],
        CVSSConfidentialityImpactContaineranalysisV1beta1.fromValue,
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
        CVSSIntegrityImpactContaineranalysisV1beta1.fromValue,
      ),
      privilegesRequired: pulumi.decodeEnumOptionalInput(
        map['privilegesRequired'],
        CVSSPrivilegesRequiredContaineranalysisV1beta1.fromValue,
      ),
      scope: pulumi.decodeEnumOptionalInput(
        map['scope'],
        CVSSScopeContaineranalysisV1beta1.fromValue,
      ),
      userInteraction: pulumi.decodeEnumOptionalInput(
        map['userInteraction'],
        CVSSUserInteractionContaineranalysisV1beta1.fromValue,
      ),
    );
  }
}
