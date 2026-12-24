// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cvssattack_complexity.dart';
import 'cvssattack_vector.dart';
import 'cvssauthentication.dart';
import 'cvssavailability_impact.dart';
import 'cvssconfidentiality_impact.dart';
import 'cvssintegrity_impact.dart';
import 'cvssprivileges_required.dart';
import 'cvssscope.dart';
import 'cvssuser_interaction.dart';

/// Common Vulnerability Scoring System. For details, see https://www.first.org/cvss/specification-document This is a message we will try to use for storing various versions of CVSS rather than making a separate proto for storing a specific version.
class const CVSS({
  final pulumi.Input<CVSSAttackComplexity?>? attackComplexity,

  /// Base Metrics Represents the intrinsic characteristics of a vulnerability that are constant over time and across user environments.
  final pulumi.Input<CVSSAttackVector?>? attackVector,
  final pulumi.Input<CVSSAuthentication?>? authentication,
  final pulumi.Input<CVSSAvailabilityImpact?>? availabilityImpact,

  /// The base score is a function of the base metric scores.
  final pulumi.Input<double?>? baseScore,
  final pulumi.Input<CVSSConfidentialityImpact?>? confidentialityImpact,
  final pulumi.Input<double?>? exploitabilityScore,
  final pulumi.Input<double?>? impactScore,
  final pulumi.Input<CVSSIntegrityImpact?>? integrityImpact,
  final pulumi.Input<CVSSPrivilegesRequired?>? privilegesRequired,
  final pulumi.Input<CVSSScope?>? scope,
  final pulumi.Input<CVSSUserInteraction?>? userInteraction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attackComplexity':
          ?pulumi.Input.mapOptionalInputValue<CVSSAttackComplexity, String>(
            attackComplexity,
            (value) => value.wireValue,
          ),
      'attackVector':
          ?pulumi.Input.mapOptionalInputValue<CVSSAttackVector, String>(
            attackVector,
            (value) => value.wireValue,
          ),
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<CVSSAuthentication, String>(
            authentication,
            (value) => value.wireValue,
          ),
      'availabilityImpact':
          ?pulumi.Input.mapOptionalInputValue<CVSSAvailabilityImpact, String>(
            availabilityImpact,
            (value) => value.wireValue,
          ),
      'baseScore': ?baseScore,
      'confidentialityImpact':
          ?pulumi.Input.mapOptionalInputValue<
            CVSSConfidentialityImpact,
            String
          >(confidentialityImpact, (value) => value.wireValue),
      'exploitabilityScore': ?exploitabilityScore,
      'impactScore': ?impactScore,
      'integrityImpact':
          ?pulumi.Input.mapOptionalInputValue<CVSSIntegrityImpact, String>(
            integrityImpact,
            (value) => value.wireValue,
          ),
      'privilegesRequired':
          ?pulumi.Input.mapOptionalInputValue<CVSSPrivilegesRequired, String>(
            privilegesRequired,
            (value) => value.wireValue,
          ),
      'scope': ?pulumi.Input.mapOptionalInputValue<CVSSScope, String>(
        scope,
        (value) => value.wireValue,
      ),
      'userInteraction':
          ?pulumi.Input.mapOptionalInputValue<CVSSUserInteraction, String>(
            userInteraction,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attackComplexity: pulumi.decodeEnumOptionalInput(
        map['attackComplexity'],
        CVSSAttackComplexity.fromValue,
      ),
      attackVector: pulumi.decodeEnumOptionalInput(
        map['attackVector'],
        CVSSAttackVector.fromValue,
      ),
      authentication: pulumi.decodeEnumOptionalInput(
        map['authentication'],
        CVSSAuthentication.fromValue,
      ),
      availabilityImpact: pulumi.decodeEnumOptionalInput(
        map['availabilityImpact'],
        CVSSAvailabilityImpact.fromValue,
      ),
      baseScore: pulumi.decodeOptionalInput(
        map['baseScore'],
        pulumi.decodeNumber,
      ),
      confidentialityImpact: pulumi.decodeEnumOptionalInput(
        map['confidentialityImpact'],
        CVSSConfidentialityImpact.fromValue,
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
        CVSSIntegrityImpact.fromValue,
      ),
      privilegesRequired: pulumi.decodeEnumOptionalInput(
        map['privilegesRequired'],
        CVSSPrivilegesRequired.fromValue,
      ),
      scope: pulumi.decodeEnumOptionalInput(map['scope'], CVSSScope.fromValue),
      userInteraction: pulumi.decodeEnumOptionalInput(
        map['userInteraction'],
        CVSSUserInteraction.fromValue,
      ),
    );
  }
}
