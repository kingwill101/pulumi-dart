// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_initiative_assignment_properties_response.dart';

/// The properties of policy initiatives applied to the management group.
class const ManagementGroupPropertiesResponse({
  /// Array of policy initiatives applied to the management group.
  required final pulumi.Input<
    List<PolicyInitiativeAssignmentPropertiesResponse>
  >
  policyInitiativesAssignmentProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyInitiativesAssignmentProperties':
          pulumi.Input.mapInputValue<
            List<PolicyInitiativeAssignmentPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            policyInitiativesAssignmentProperties,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyInitiativeAssignmentPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyInitiativesAssignmentProperties: pulumi.decodeInput(
        map['policyInitiativesAssignmentProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyInitiativeAssignmentPropertiesResponse.fromMap,
        ),
      ),
    );
  }
}
