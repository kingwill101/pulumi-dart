// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_assignment_properties_policy_response.dart';
import 'policy_assignment_properties_role_definition_response.dart';
import 'policy_assignment_properties_scope_response.dart';

/// Expanded info of resource scope, role definition and policy
class const PolicyAssignmentPropertiesResponse({
  /// Details of the policy
  final pulumi.Input<PolicyAssignmentPropertiesPolicyResponse?>? policy,

  /// Details of role definition
  final pulumi.Input<PolicyAssignmentPropertiesRoleDefinitionResponse?>?
  roleDefinition,

  /// Details of the resource scope
  final pulumi.Input<PolicyAssignmentPropertiesScopeResponse?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyAssignmentPropertiesPolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'roleDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyAssignmentPropertiesRoleDefinitionResponse,
            Map<String, dynamic>
          >(roleDefinition, (value) => value.toMap()),
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyAssignmentPropertiesScopeResponse,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        PolicyAssignmentPropertiesPolicyResponse.fromMap,
      ),
      roleDefinition: pulumi.decodeOptionalObjectInput(
        map['roleDefinition'],
        PolicyAssignmentPropertiesRoleDefinitionResponse.fromMap,
      ),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        PolicyAssignmentPropertiesScopeResponse.fromMap,
      ),
    );
  }
}
