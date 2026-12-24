// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partial_assessment_properties.dart';

/// {@template pulumi_security_security_standard_args_doc}
/// The set of arguments for SecurityStandard.
/// {@endtemplate}
/// {@macro pulumi_security_security_standard_args_doc}
class const SecurityStandardArgs({
  /// List of assessment keys to apply to standard scope.
  final pulumi.Input<List<PartialAssessmentProperties>?>? assessments,

  /// List of all standard supported clouds.
  final pulumi.Input<List<dynamic>?>? cloudProviders,

  /// Description of the standard
  final pulumi.Input<String?>? description,

  /// Display name of the standard, equivalent to the standardId
  final pulumi.Input<String?>? displayName,

  /// The policy set definition id associated with the standard.
  final pulumi.Input<String?>? policySetDefinitionId,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> scope,

  /// The Security Standard key - unique key for the standard type
  final pulumi.Input<String?>? standardId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessments':
          ?pulumi.Input.mapOptionalInputValue<
            List<PartialAssessmentProperties>,
            List<Map<String, dynamic>>
          >(
            assessments,
            (value) =>
                pulumi.Input.encodeList<
                  PartialAssessmentProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cloudProviders': ?cloudProviders,
      'description': ?description,
      'displayName': ?displayName,
      'policySetDefinitionId': ?policySetDefinitionId,
      'scope': scope,
      'standardId': ?standardId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessments: pulumi.decodeOptionalInput(
        map['assessments'],
        (value) =>
            pulumi.decodeObjectList(value, PartialAssessmentProperties.fromMap),
      ),
      cloudProviders: pulumi.decodeOptionalInput(
        map['cloudProviders'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      policySetDefinitionId: pulumi.decodeOptionalInput(
        map['policySetDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      standardId: pulumi.decodeOptionalInput(
        map['standardId'],
        pulumi.decodeString,
      ),
    );
  }
}
