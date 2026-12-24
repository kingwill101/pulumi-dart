// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cvssv3_attack_complexity.dart';
import 'cvssv3_attack_vector.dart';
import 'cvssv3_availability_impact.dart';
import 'cvssv3_confidentiality_impact.dart';
import 'cvssv3_integrity_impact.dart';
import 'cvssv3_privileges_required.dart';
import 'cvssv3_scope.dart';
import 'cvssv3_user_interaction.dart';

/// Common Vulnerability Scoring System version 3. For details, see https://www.first.org/cvss/specification-document
class const CVSSv3({
  final pulumi.Input<CVSSv3AttackComplexity?>? attackComplexity,

  /// Base Metrics Represents the intrinsic characteristics of a vulnerability that are constant over time and across user environments.
  final pulumi.Input<CVSSv3AttackVector?>? attackVector,
  final pulumi.Input<CVSSv3AvailabilityImpact?>? availabilityImpact,

  /// The base score is a function of the base metric scores.
  final pulumi.Input<double?>? baseScore,
  final pulumi.Input<CVSSv3ConfidentialityImpact?>? confidentialityImpact,
  final pulumi.Input<double?>? exploitabilityScore,
  final pulumi.Input<double?>? impactScore,
  final pulumi.Input<CVSSv3IntegrityImpact?>? integrityImpact,
  final pulumi.Input<CVSSv3PrivilegesRequired?>? privilegesRequired,
  final pulumi.Input<CVSSv3Scope?>? scope,
  final pulumi.Input<CVSSv3UserInteraction?>? userInteraction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attackComplexity':
          ?pulumi.Input.mapOptionalInputValue<CVSSv3AttackComplexity, String>(
            attackComplexity,
            (value) => value.wireValue,
          ),
      'attackVector':
          ?pulumi.Input.mapOptionalInputValue<CVSSv3AttackVector, String>(
            attackVector,
            (value) => value.wireValue,
          ),
      'availabilityImpact':
          ?pulumi.Input.mapOptionalInputValue<CVSSv3AvailabilityImpact, String>(
            availabilityImpact,
            (value) => value.wireValue,
          ),
      'baseScore': ?baseScore,
      'confidentialityImpact':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSv3ConfidentialityImpact,
            String
          >(confidentialityImpact, (value) => value.wireValue),
      'exploitabilityScore': ?exploitabilityScore,
      'impactScore': ?impactScore,
      'integrityImpact':
          ?pulumi.Input.mapOptionalInputValue<CVSSv3IntegrityImpact, String>(
            integrityImpact,
            (value) => value.wireValue,
          ),
      'privilegesRequired':
          ?pulumi.Input.mapOptionalInputValue<CVSSv3PrivilegesRequired, String>(
            privilegesRequired,
            (value) => value.wireValue,
          ),
      'scope': ?pulumi.Input.mapOptionalInputValue<CVSSv3Scope, String>(
        scope,
        (value) => value.wireValue,
      ),
      'userInteraction':
          ?pulumi.Input.mapOptionalInputValue<CVSSv3UserInteraction, String>(
            userInteraction,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attackComplexity: pulumi.decodeEnumOptionalInput(
        map['attackComplexity'],
        CVSSv3AttackComplexity.fromValue,
      ),
      attackVector: pulumi.decodeEnumOptionalInput(
        map['attackVector'],
        CVSSv3AttackVector.fromValue,
      ),
      availabilityImpact: pulumi.decodeEnumOptionalInput(
        map['availabilityImpact'],
        CVSSv3AvailabilityImpact.fromValue,
      ),
      baseScore: pulumi.decodeOptionalInput(
        map['baseScore'],
        pulumi.decodeNumber,
      ),
      confidentialityImpact: pulumi.decodeEnumOptionalInput(
        map['confidentialityImpact'],
        CVSSv3ConfidentialityImpact.fromValue,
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
        CVSSv3IntegrityImpact.fromValue,
      ),
      privilegesRequired: pulumi.decodeEnumOptionalInput(
        map['privilegesRequired'],
        CVSSv3PrivilegesRequired.fromValue,
      ),
      scope: pulumi.decodeEnumOptionalInput(
        map['scope'],
        CVSSv3Scope.fromValue,
      ),
      userInteraction: pulumi.decodeEnumOptionalInput(
        map['userInteraction'],
        CVSSv3UserInteraction.fromValue,
      ),
    );
  }
}
