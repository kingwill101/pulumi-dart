// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_maintenance_window_allowed.dart';
import 'kubernetes_cluster_maintenance_window_not_allowed.dart';

class const KubernetesClusterMaintenanceWindow({
  /// One or more `allowed` blocks as defined below.
  final pulumi.Input<List<KubernetesClusterMaintenanceWindowAllowed>?>?
  alloweds,

  /// One or more `notAllowed` block as defined below.
  final pulumi.Input<List<KubernetesClusterMaintenanceWindowNotAllowed>?>?
  notAlloweds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alloweds':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesClusterMaintenanceWindowAllowed>,
            List<Map<String, dynamic>>
          >(
            alloweds,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesClusterMaintenanceWindowAllowed,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notAlloweds':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesClusterMaintenanceWindowNotAllowed>,
            List<Map<String, dynamic>>
          >(
            notAlloweds,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesClusterMaintenanceWindowNotAllowed,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alloweds: pulumi.decodeOptionalInput(
        map['alloweds'],
        (value) => pulumi.decodeObjectList(
          value,
          KubernetesClusterMaintenanceWindowAllowed.fromMap,
        ),
      ),
      notAlloweds: pulumi.decodeOptionalInput(
        map['notAlloweds'],
        (value) => pulumi.decodeObjectList(
          value,
          KubernetesClusterMaintenanceWindowNotAllowed.fromMap,
        ),
      ),
    );
  }
}
