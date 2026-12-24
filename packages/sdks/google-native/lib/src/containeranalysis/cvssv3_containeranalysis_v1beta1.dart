// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cvssv3_attack_complexity_containeranalysis_v1beta1.dart';
import 'cvssv3_attack_vector_containeranalysis_v1beta1.dart';
import 'cvssv3_availability_impact_containeranalysis_v1beta1.dart';
import 'cvssv3_confidentiality_impact_containeranalysis_v1beta1.dart';
import 'cvssv3_integrity_impact_containeranalysis_v1beta1.dart';
import 'cvssv3_privileges_required_containeranalysis_v1beta1.dart';
import 'cvssv3_scope_containeranalysis_v1beta1.dart';
import 'cvssv3_user_interaction_containeranalysis_v1beta1.dart';

/// Deprecated. Common Vulnerability Scoring System version 3. For details, see https://www.first.org/cvss/specification-document
class const CVSSv3ContaineranalysisV1beta1({
  final pulumi.Input<CVSSv3AttackComplexityContaineranalysisV1beta1?>?
  attackComplexity,

  /// Base Metrics Represents the intrinsic characteristics of a vulnerability that are constant over time and across user environments.
  final pulumi.Input<CVSSv3AttackVectorContaineranalysisV1beta1?>? attackVector,
  final pulumi.Input<CVSSv3AvailabilityImpactContaineranalysisV1beta1?>?
  availabilityImpact,

  /// The base score is a function of the base metric scores.
  final pulumi.Input<double?>? baseScore,
  final pulumi.Input<CVSSv3ConfidentialityImpactContaineranalysisV1beta1?>?
  confidentialityImpact,
  final pulumi.Input<double?>? exploitabilityScore,
  final pulumi.Input<double?>? impactScore,
  final pulumi.Input<CVSSv3IntegrityImpactContaineranalysisV1beta1?>?
  integrityImpact,
  final pulumi.Input<CVSSv3PrivilegesRequiredContaineranalysisV1beta1?>?
  privilegesRequired,
  final pulumi.Input<CVSSv3ScopeContaineranalysisV1beta1?>? scope,
  final pulumi.Input<CVSSv3UserInteractionContaineranalysisV1beta1?>?
  userInteraction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attackComplexity':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSv3AttackComplexityContaineranalysisV1beta1,
            String
          >(attackComplexity, (value) => value.wireValue),
      'attackVector':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSv3AttackVectorContaineranalysisV1beta1,
            String
          >(attackVector, (value) => value.wireValue),
      'availabilityImpact':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSv3AvailabilityImpactContaineranalysisV1beta1,
            String
          >(availabilityImpact, (value) => value.wireValue),
      'baseScore': ?baseScore,
      'confidentialityImpact':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSv3ConfidentialityImpactContaineranalysisV1beta1,
            String
          >(confidentialityImpact, (value) => value.wireValue),
      'exploitabilityScore': ?exploitabilityScore,
      'impactScore': ?impactScore,
      'integrityImpact':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSv3IntegrityImpactContaineranalysisV1beta1,
            String
          >(integrityImpact, (value) => value.wireValue),
      'privilegesRequired':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSv3PrivilegesRequiredContaineranalysisV1beta1,
            String
          >(privilegesRequired, (value) => value.wireValue),
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSv3ScopeContaineranalysisV1beta1,
            String
          >(scope, (value) => value.wireValue),
      'userInteraction':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSv3UserInteractionContaineranalysisV1beta1,
            String
          >(userInteraction, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attackComplexity: pulumi.decodeEnumOptionalInput(
        map['attackComplexity'],
        CVSSv3AttackComplexityContaineranalysisV1beta1.fromValue,
      ),
      attackVector: pulumi.decodeEnumOptionalInput(
        map['attackVector'],
        CVSSv3AttackVectorContaineranalysisV1beta1.fromValue,
      ),
      availabilityImpact: pulumi.decodeEnumOptionalInput(
        map['availabilityImpact'],
        CVSSv3AvailabilityImpactContaineranalysisV1beta1.fromValue,
      ),
      baseScore: pulumi.decodeOptionalInput(
        map['baseScore'],
        pulumi.decodeNumber,
      ),
      confidentialityImpact: pulumi.decodeEnumOptionalInput(
        map['confidentialityImpact'],
        CVSSv3ConfidentialityImpactContaineranalysisV1beta1.fromValue,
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
        CVSSv3IntegrityImpactContaineranalysisV1beta1.fromValue,
      ),
      privilegesRequired: pulumi.decodeEnumOptionalInput(
        map['privilegesRequired'],
        CVSSv3PrivilegesRequiredContaineranalysisV1beta1.fromValue,
      ),
      scope: pulumi.decodeEnumOptionalInput(
        map['scope'],
        CVSSv3ScopeContaineranalysisV1beta1.fromValue,
      ),
      userInteraction: pulumi.decodeEnumOptionalInput(
        map['userInteraction'],
        CVSSv3UserInteractionContaineranalysisV1beta1.fromValue,
      ),
    );
  }
}
