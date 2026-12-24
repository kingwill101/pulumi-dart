// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_addon_profile_response_identity.dart';

/// A Kubernetes add-on profile for a managed cluster.
class const ManagedClusterAddonProfileResponse({
  /// Key-value pairs for configuring an add-on.
  final pulumi.Input<Map<String, String>?>? config,

  /// Whether the add-on is enabled or not.
  required final pulumi.Input<bool> enabled,

  /// Information of user assigned identity used by this add-on.
  required final pulumi.Input<ManagedClusterAddonProfileResponseIdentity>
  identity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config': ?config,
      'enabled': enabled,
      'identity':
          pulumi.Input.mapInputValue<
            ManagedClusterAddonProfileResponseIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalInput(
        map['config'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      identity: pulumi.decodeObjectInput(
        map['identity'],
        ManagedClusterAddonProfileResponseIdentity.fromMap,
      ),
    );
  }
}
