// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_management_membership_spec_gkehub_v1beta.dart';
import 'identity_service_membership_spec_gkehub_v1beta.dart';
import 'policy_controller_membership_spec_gkehub_v1beta.dart';
import 'service_mesh_membership_spec_gkehub_v1beta.dart';

/// CommonFleetDefaultMemberConfigSpec contains default configuration information for memberships of a fleet
class const CommonFleetDefaultMemberConfigSpecGkehubV1beta({
  /// Config Management-specific spec.
  final pulumi.Input<ConfigManagementMembershipSpecGkehubV1beta?>?
  configmanagement,

  /// Identity Service-specific spec.
  final pulumi.Input<IdentityServiceMembershipSpecGkehubV1beta?>?
  identityservice,

  /// Anthos Service Mesh-specific spec
  final pulumi.Input<ServiceMeshMembershipSpecGkehubV1beta?>? mesh,

  /// Policy Controller spec.
  final pulumi.Input<PolicyControllerMembershipSpecGkehubV1beta?>?
  policycontroller,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configmanagement':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigManagementMembershipSpecGkehubV1beta,
            Map<String, dynamic>
          >(configmanagement, (value) => value.toMap()),
      'identityservice':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityServiceMembershipSpecGkehubV1beta,
            Map<String, dynamic>
          >(identityservice, (value) => value.toMap()),
      'mesh':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceMeshMembershipSpecGkehubV1beta,
            Map<String, dynamic>
          >(mesh, (value) => value.toMap()),
      'policycontroller':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyControllerMembershipSpecGkehubV1beta,
            Map<String, dynamic>
          >(policycontroller, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configmanagement: pulumi.decodeOptionalObjectInput(
        map['configmanagement'],
        ConfigManagementMembershipSpecGkehubV1beta.fromMap,
      ),
      identityservice: pulumi.decodeOptionalObjectInput(
        map['identityservice'],
        IdentityServiceMembershipSpecGkehubV1beta.fromMap,
      ),
      mesh: pulumi.decodeOptionalObjectInput(
        map['mesh'],
        ServiceMeshMembershipSpecGkehubV1beta.fromMap,
      ),
      policycontroller: pulumi.decodeOptionalObjectInput(
        map['policycontroller'],
        PolicyControllerMembershipSpecGkehubV1beta.fromMap,
      ),
    );
  }
}
