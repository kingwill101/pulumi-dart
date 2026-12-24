// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_assigned_identity.dart';

/// Details about the pod identity assigned to the Managed Cluster.
class const ManagedClusterPodIdentity({
  /// The binding selector to use for the AzureIdentityBinding resource.
  final pulumi.Input<String?>? bindingSelector,

  /// The user assigned identity details.
  required final pulumi.Input<UserAssignedIdentity> identity,

  /// The name of the pod identity.
  required final pulumi.Input<String> name,

  /// The namespace of the pod identity.
  required final pulumi.Input<String> namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindingSelector': ?bindingSelector,
      'identity':
          pulumi.Input.mapInputValue<
            UserAssignedIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'name': name,
      'namespace': namespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindingSelector: pulumi.decodeOptionalInput(
        map['bindingSelector'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeObjectInput(
        map['identity'],
        UserAssignedIdentity.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
    );
  }
}
