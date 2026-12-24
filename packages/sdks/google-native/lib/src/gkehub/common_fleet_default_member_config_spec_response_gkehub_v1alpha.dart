// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_management_membership_spec_response_gkehub_v1alpha.dart';
import 'identity_service_membership_spec_response_gkehub_v1alpha.dart';
import 'policy_controller_membership_spec_response_gkehub_v1alpha.dart';
import 'service_mesh_membership_spec_response_gkehub_v1alpha.dart';

/// CommonFleetDefaultMemberConfigSpec contains default configuration information for memberships of a fleet
class const CommonFleetDefaultMemberConfigSpecResponseGkehubV1alpha({
  /// Config Management-specific spec.
  required final pulumi.Input<
    ConfigManagementMembershipSpecResponseGkehubV1alpha
  >
  configmanagement,

  /// Identity Service-specific spec.
  required final pulumi.Input<
    IdentityServiceMembershipSpecResponseGkehubV1alpha
  >
  identityservice,

  /// Anthos Service Mesh-specific spec
  required final pulumi.Input<ServiceMeshMembershipSpecResponseGkehubV1alpha>
  mesh,

  /// Policy Controller spec.
  required final pulumi.Input<
    PolicyControllerMembershipSpecResponseGkehubV1alpha
  >
  policycontroller,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configmanagement':
          pulumi.Input.mapInputValue<
            ConfigManagementMembershipSpecResponseGkehubV1alpha,
            Map<String, dynamic>
          >(configmanagement, (value) => value.toMap()),
      'identityservice':
          pulumi.Input.mapInputValue<
            IdentityServiceMembershipSpecResponseGkehubV1alpha,
            Map<String, dynamic>
          >(identityservice, (value) => value.toMap()),
      'mesh':
          pulumi.Input.mapInputValue<
            ServiceMeshMembershipSpecResponseGkehubV1alpha,
            Map<String, dynamic>
          >(mesh, (value) => value.toMap()),
      'policycontroller':
          pulumi.Input.mapInputValue<
            PolicyControllerMembershipSpecResponseGkehubV1alpha,
            Map<String, dynamic>
          >(policycontroller, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configmanagement: pulumi.decodeObjectInput(
        map['configmanagement'],
        ConfigManagementMembershipSpecResponseGkehubV1alpha.fromMap,
      ),
      identityservice: pulumi.decodeObjectInput(
        map['identityservice'],
        IdentityServiceMembershipSpecResponseGkehubV1alpha.fromMap,
      ),
      mesh: pulumi.decodeObjectInput(
        map['mesh'],
        ServiceMeshMembershipSpecResponseGkehubV1alpha.fromMap,
      ),
      policycontroller: pulumi.decodeObjectInput(
        map['policycontroller'],
        PolicyControllerMembershipSpecResponseGkehubV1alpha.fromMap,
      ),
    );
  }
}
