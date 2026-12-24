// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_mesh_membership_spec_control_plane_gkehub_v1beta.dart';
import 'service_mesh_membership_spec_management_gkehub_v1beta.dart';

/// **Service Mesh**: Spec for a single Membership for the servicemesh feature
class const ServiceMeshMembershipSpecGkehubV1beta({
  /// Deprecated: use `management` instead Enables automatic control plane management.
  final pulumi.Input<ServiceMeshMembershipSpecControlPlaneGkehubV1beta?>?
  controlPlane,

  /// Enables automatic Service Mesh management.
  final pulumi.Input<ServiceMeshMembershipSpecManagementGkehubV1beta?>?
  management,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlPlane':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceMeshMembershipSpecControlPlaneGkehubV1beta,
            String
          >(controlPlane, (value) => value.wireValue),
      'management':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceMeshMembershipSpecManagementGkehubV1beta,
            String
          >(management, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlane: pulumi.decodeEnumOptionalInput(
        map['controlPlane'],
        ServiceMeshMembershipSpecControlPlaneGkehubV1beta.fromValue,
      ),
      management: pulumi.decodeEnumOptionalInput(
        map['management'],
        ServiceMeshMembershipSpecManagementGkehubV1beta.fromValue,
      ),
    );
  }
}
