// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_management_membership_spec_response.dart';
import 'identity_service_membership_spec_response.dart';
import 'policy_controller_membership_spec_response.dart';
import 'service_mesh_membership_spec_response.dart';

/// CommonFleetDefaultMemberConfigSpec contains default configuration information for memberships of a fleet
class const CommonFleetDefaultMemberConfigSpecResponse({
  /// Config Management-specific spec.
  required final pulumi.Input<ConfigManagementMembershipSpecResponse>
  configmanagement,

  /// Identity Service-specific spec.
  required final pulumi.Input<IdentityServiceMembershipSpecResponse>
  identityservice,

  /// Anthos Service Mesh-specific spec
  required final pulumi.Input<ServiceMeshMembershipSpecResponse> mesh,

  /// Policy Controller spec.
  required final pulumi.Input<PolicyControllerMembershipSpecResponse>
  policycontroller,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configmanagement':
          pulumi.Input.mapInputValue<
            ConfigManagementMembershipSpecResponse,
            Map<String, dynamic>
          >(configmanagement, (value) => value.toMap()),
      'identityservice':
          pulumi.Input.mapInputValue<
            IdentityServiceMembershipSpecResponse,
            Map<String, dynamic>
          >(identityservice, (value) => value.toMap()),
      'mesh':
          pulumi.Input.mapInputValue<
            ServiceMeshMembershipSpecResponse,
            Map<String, dynamic>
          >(mesh, (value) => value.toMap()),
      'policycontroller':
          pulumi.Input.mapInputValue<
            PolicyControllerMembershipSpecResponse,
            Map<String, dynamic>
          >(policycontroller, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configmanagement: pulumi.decodeObjectInput(
        map['configmanagement'],
        ConfigManagementMembershipSpecResponse.fromMap,
      ),
      identityservice: pulumi.decodeObjectInput(
        map['identityservice'],
        IdentityServiceMembershipSpecResponse.fromMap,
      ),
      mesh: pulumi.decodeObjectInput(
        map['mesh'],
        ServiceMeshMembershipSpecResponse.fromMap,
      ),
      policycontroller: pulumi.decodeObjectInput(
        map['policycontroller'],
        PolicyControllerMembershipSpecResponse.fromMap,
      ),
    );
  }
}
