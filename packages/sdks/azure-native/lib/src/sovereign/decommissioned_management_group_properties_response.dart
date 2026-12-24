// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_initiative_assignment_properties_response.dart';

/// The 'Decommissioned' management group properties.
class const DecommissionedManagementGroupPropertiesResponse({
  /// This parameter determines whether the 'Decommissioned' management group will be created. If set to true, the group will be created; if set to false, it will not be created. The default value is false.
  required final pulumi.Input<bool> create,

  /// Array of policy initiatives applied to the management group.
  required final pulumi.Input<
    List<PolicyInitiativeAssignmentPropertiesResponse>
  >
  policyInitiativesAssignmentProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'create': create,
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
      create: pulumi.decodeInput(map['create'], pulumi.decodeBool),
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
