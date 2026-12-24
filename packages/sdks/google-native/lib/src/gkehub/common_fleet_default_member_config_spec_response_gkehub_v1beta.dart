// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_management_membership_spec_response_gkehub_v1beta.dart';
import 'identity_service_membership_spec_response_gkehub_v1beta.dart';
import 'policy_controller_membership_spec_response_gkehub_v1beta.dart';
import 'service_mesh_membership_spec_response_gkehub_v1beta.dart';

/// CommonFleetDefaultMemberConfigSpec contains default configuration information for memberships of a fleet
class const CommonFleetDefaultMemberConfigSpecResponseGkehubV1beta({
  /// Config Management-specific spec.
  required final pulumi.Input<
    ConfigManagementMembershipSpecResponseGkehubV1beta
  >
  configmanagement,

  /// Identity Service-specific spec.
  required final pulumi.Input<IdentityServiceMembershipSpecResponseGkehubV1beta>
  identityservice,

  /// Anthos Service Mesh-specific spec
  required final pulumi.Input<ServiceMeshMembershipSpecResponseGkehubV1beta>
  mesh,

  /// Policy Controller spec.
  required final pulumi.Input<
    PolicyControllerMembershipSpecResponseGkehubV1beta
  >
  policycontroller,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configmanagement':
          pulumi.Input.mapInputValue<
            ConfigManagementMembershipSpecResponseGkehubV1beta,
            Map<String, dynamic>
          >(configmanagement, (value) => value.toMap()),
      'identityservice':
          pulumi.Input.mapInputValue<
            IdentityServiceMembershipSpecResponseGkehubV1beta,
            Map<String, dynamic>
          >(identityservice, (value) => value.toMap()),
      'mesh':
          pulumi.Input.mapInputValue<
            ServiceMeshMembershipSpecResponseGkehubV1beta,
            Map<String, dynamic>
          >(mesh, (value) => value.toMap()),
      'policycontroller':
          pulumi.Input.mapInputValue<
            PolicyControllerMembershipSpecResponseGkehubV1beta,
            Map<String, dynamic>
          >(policycontroller, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configmanagement: pulumi.decodeObjectInput(
        map['configmanagement'],
        ConfigManagementMembershipSpecResponseGkehubV1beta.fromMap,
      ),
      identityservice: pulumi.decodeObjectInput(
        map['identityservice'],
        IdentityServiceMembershipSpecResponseGkehubV1beta.fromMap,
      ),
      mesh: pulumi.decodeObjectInput(
        map['mesh'],
        ServiceMeshMembershipSpecResponseGkehubV1beta.fromMap,
      ),
      policycontroller: pulumi.decodeObjectInput(
        map['policycontroller'],
        PolicyControllerMembershipSpecResponseGkehubV1beta.fromMap,
      ),
    );
  }
}
