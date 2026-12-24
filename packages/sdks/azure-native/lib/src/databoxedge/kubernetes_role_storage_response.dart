// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_role_storage_class_info_response.dart';
import 'mount_point_map_response.dart';

/// Kubernetes role storage resource
class const KubernetesRoleStorageResponse({
  /// Mount points of shares in role(s).
  final pulumi.Input<List<MountPointMapResponse>?>? endpoints,

  /// Kubernetes storage class info.
  required final pulumi.Input<List<KubernetesRoleStorageClassInfoResponse>>
  storageClasses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<MountPointMapResponse>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  MountPointMapResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageClasses':
          pulumi.Input.mapInputValue<
            List<KubernetesRoleStorageClassInfoResponse>,
            List<Map<String, dynamic>>
          >(
            storageClasses,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesRoleStorageClassInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) =>
            pulumi.decodeObjectList(value, MountPointMapResponse.fromMap),
      ),
      storageClasses: pulumi.decodeInput(
        map['storageClasses'],
        (value) => pulumi.decodeObjectList(
          value,
          KubernetesRoleStorageClassInfoResponse.fromMap,
        ),
      ),
    );
  }
}
