// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_mesh_membership_spec_control_plane.dart';
import 'service_mesh_membership_spec_management.dart';

/// **Service Mesh**: Spec for a single Membership for the servicemesh feature
class const ServiceMeshMembershipSpec({
  /// Deprecated: use `management` instead Enables automatic control plane management.
  final pulumi.Input<ServiceMeshMembershipSpecControlPlane?>? controlPlane,

  /// Enables automatic Service Mesh management.
  final pulumi.Input<ServiceMeshMembershipSpecManagement?>? management,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlPlane':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceMeshMembershipSpecControlPlane,
            String
          >(controlPlane, (value) => value.wireValue),
      'management':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceMeshMembershipSpecManagement,
            String
          >(management, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlane: pulumi.decodeEnumOptionalInput(
        map['controlPlane'],
        ServiceMeshMembershipSpecControlPlane.fromValue,
      ),
      management: pulumi.decodeEnumOptionalInput(
        map['management'],
        ServiceMeshMembershipSpecManagement.fromValue,
      ),
    );
  }
}
