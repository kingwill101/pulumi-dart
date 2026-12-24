// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Fleet is the fleet configuration for the cluster.
class const FleetResponseContainerV1beta1({
  /// [Output only] The full resource name of the registered fleet membership of the cluster, in the format `//gkehub.googleapis.com/projects/*/locations/*/memberships/*`.
  required final pulumi.Input<String> membership,

  /// [Output only] Whether the cluster has been registered through the fleet API.
  required final pulumi.Input<bool> preRegistered,

  /// The Fleet host project(project ID or project number) where this cluster will be registered to. This field cannot be changed after the cluster has been registered.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'membership': membership,
      'preRegistered': preRegistered,
      'project': project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      membership: pulumi.decodeInput(map['membership'], pulumi.decodeString),
      preRegistered: pulumi.decodeInput(
        map['preRegistered'],
        pulumi.decodeBool,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
