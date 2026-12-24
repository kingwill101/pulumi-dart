// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_control_plane_local.dart';
import 'cluster_control_plane_remote.dart';

class const ClusterControlPlane({
  /// Local control plane configuration.
  /// Structure is documented below.
  final pulumi.Input<ClusterControlPlaneLocal?>? local,

  /// Remote control plane configuration.
  /// Structure is documented below.
  final pulumi.Input<ClusterControlPlaneRemote?>? remote,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'local':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterControlPlaneLocal,
            Map<String, dynamic>
          >(local, (value) => value.toMap()),
      'remote':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterControlPlaneRemote,
            Map<String, dynamic>
          >(remote, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      local: pulumi.decodeOptionalObjectInput(
        map['local'],
        ClusterControlPlaneLocal.fromMap,
      ),
      remote: pulumi.decodeOptionalObjectInput(
        map['remote'],
        ClusterControlPlaneRemote.fromMap,
      ),
    );
  }
}
