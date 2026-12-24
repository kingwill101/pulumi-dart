// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'common_assigned_standard_item.dart';
import 'standard_assignment_properties_attestation_data.dart';
import 'standard_assignment_properties_exemption_data.dart';

/// {@template pulumi_security_standard_assignment_args_doc}
/// The set of arguments for StandardAssignment.
/// {@endtemplate}
/// {@macro pulumi_security_standard_assignment_args_doc}
class const StandardAssignmentArgs({
  /// Standard item with key as applied to this standard assignment over the given scope
  final pulumi.Input<CommonAssignedStandardItem?>? assignedStandard,

  /// Additional data about assignment that has Attest effect
  final pulumi.Input<StandardAssignmentPropertiesAttestationData?>?
  attestationData,

  /// Description of the standardAssignment
  final pulumi.Input<String?>? description,

  /// Display name of the standardAssignment
  final pulumi.Input<String?>? displayName,

  /// Expected effect of this assignment (Audit/Exempt/Attest)
  final pulumi.Input<dynamic>? effect,

  /// Excluded scopes, filter out the descendants of the scope (on management scopes)
  final pulumi.Input<List<String>?>? excludedScopes,

  /// Additional data about assignment that has Exempt effect
  final pulumi.Input<StandardAssignmentPropertiesExemptionData?>? exemptionData,

  /// Expiration date of this assignment as a full ISO date
  final pulumi.Input<String?>? expiresOn,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceId,

  /// The standard assignments assignment key - unique key for the standard assignment
  final pulumi.Input<String?>? standardAssignmentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedStandard':
          ?pulumi.Input.mapOptionalInputValue<
            CommonAssignedStandardItem,
            Map<String, dynamic>
          >(assignedStandard, (value) => value.toMap()),
      'attestationData':
          ?pulumi.Input.mapOptionalInputValue<
            StandardAssignmentPropertiesAttestationData,
            Map<String, dynamic>
          >(attestationData, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'effect': ?effect,
      'excludedScopes': ?excludedScopes,
      'exemptionData':
          ?pulumi.Input.mapOptionalInputValue<
            StandardAssignmentPropertiesExemptionData,
            Map<String, dynamic>
          >(exemptionData, (value) => value.toMap()),
      'expiresOn': ?expiresOn,
      'resourceId': resourceId,
      'standardAssignmentName': ?standardAssignmentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedStandard: pulumi.decodeOptionalObjectInput(
        map['assignedStandard'],
        CommonAssignedStandardItem.fromMap,
      ),
      attestationData: pulumi.decodeOptionalObjectInput(
        map['attestationData'],
        StandardAssignmentPropertiesAttestationData.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      effect: pulumi.decodeOptionalInput(map['effect'], (value) => value),
      excludedScopes: pulumi.decodeOptionalInput(
        map['excludedScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exemptionData: pulumi.decodeOptionalObjectInput(
        map['exemptionData'],
        StandardAssignmentPropertiesExemptionData.fromMap,
      ),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      standardAssignmentName: pulumi.decodeOptionalInput(
        map['standardAssignmentName'],
        pulumi.decodeString,
      ),
    );
  }
}
