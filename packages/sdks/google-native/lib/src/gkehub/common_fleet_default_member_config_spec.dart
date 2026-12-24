// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_management_membership_spec.dart';
import 'identity_service_membership_spec.dart';
import 'policy_controller_membership_spec.dart';
import 'service_mesh_membership_spec.dart';

/// CommonFleetDefaultMemberConfigSpec contains default configuration information for memberships of a fleet
class const CommonFleetDefaultMemberConfigSpec({
  /// Config Management-specific spec.
  final pulumi.Input<ConfigManagementMembershipSpec?>? configmanagement,

  /// Identity Service-specific spec.
  final pulumi.Input<IdentityServiceMembershipSpec?>? identityservice,

  /// Anthos Service Mesh-specific spec
  final pulumi.Input<ServiceMeshMembershipSpec?>? mesh,

  /// Policy Controller spec.
  final pulumi.Input<PolicyControllerMembershipSpec?>? policycontroller,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configmanagement':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigManagementMembershipSpec,
            Map<String, dynamic>
          >(configmanagement, (value) => value.toMap()),
      'identityservice':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityServiceMembershipSpec,
            Map<String, dynamic>
          >(identityservice, (value) => value.toMap()),
      'mesh':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceMeshMembershipSpec,
            Map<String, dynamic>
          >(mesh, (value) => value.toMap()),
      'policycontroller':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyControllerMembershipSpec,
            Map<String, dynamic>
          >(policycontroller, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configmanagement: pulumi.decodeOptionalObjectInput(
        map['configmanagement'],
        ConfigManagementMembershipSpec.fromMap,
      ),
      identityservice: pulumi.decodeOptionalObjectInput(
        map['identityservice'],
        IdentityServiceMembershipSpec.fromMap,
      ),
      mesh: pulumi.decodeOptionalObjectInput(
        map['mesh'],
        ServiceMeshMembershipSpec.fromMap,
      ),
      policycontroller: pulumi.decodeOptionalObjectInput(
        map['policycontroller'],
        PolicyControllerMembershipSpec.fromMap,
      ),
    );
  }
}
