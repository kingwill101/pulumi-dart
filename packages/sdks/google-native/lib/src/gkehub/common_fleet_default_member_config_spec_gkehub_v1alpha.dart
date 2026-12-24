// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_management_membership_spec_gkehub_v1alpha.dart';
import 'identity_service_membership_spec_gkehub_v1alpha.dart';
import 'policy_controller_membership_spec_gkehub_v1alpha.dart';
import 'service_mesh_membership_spec_gkehub_v1alpha.dart';

/// CommonFleetDefaultMemberConfigSpec contains default configuration information for memberships of a fleet
class const CommonFleetDefaultMemberConfigSpecGkehubV1alpha({
  /// Config Management-specific spec.
  final pulumi.Input<ConfigManagementMembershipSpecGkehubV1alpha?>?
  configmanagement,

  /// Identity Service-specific spec.
  final pulumi.Input<IdentityServiceMembershipSpecGkehubV1alpha?>?
  identityservice,

  /// Anthos Service Mesh-specific spec
  final pulumi.Input<ServiceMeshMembershipSpecGkehubV1alpha?>? mesh,

  /// Policy Controller spec.
  final pulumi.Input<PolicyControllerMembershipSpecGkehubV1alpha?>?
  policycontroller,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configmanagement':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigManagementMembershipSpecGkehubV1alpha,
            Map<String, dynamic>
          >(configmanagement, (value) => value.toMap()),
      'identityservice':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityServiceMembershipSpecGkehubV1alpha,
            Map<String, dynamic>
          >(identityservice, (value) => value.toMap()),
      'mesh':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceMeshMembershipSpecGkehubV1alpha,
            Map<String, dynamic>
          >(mesh, (value) => value.toMap()),
      'policycontroller':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyControllerMembershipSpecGkehubV1alpha,
            Map<String, dynamic>
          >(policycontroller, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configmanagement: pulumi.decodeOptionalObjectInput(
        map['configmanagement'],
        ConfigManagementMembershipSpecGkehubV1alpha.fromMap,
      ),
      identityservice: pulumi.decodeOptionalObjectInput(
        map['identityservice'],
        IdentityServiceMembershipSpecGkehubV1alpha.fromMap,
      ),
      mesh: pulumi.decodeOptionalObjectInput(
        map['mesh'],
        ServiceMeshMembershipSpecGkehubV1alpha.fromMap,
      ),
      policycontroller: pulumi.decodeOptionalObjectInput(
        map['policycontroller'],
        PolicyControllerMembershipSpecGkehubV1alpha.fromMap,
      ),
    );
  }
}
