// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Kubernetes add-on profile for a managed cluster.
class const ManagedClusterAddonProfile({
  /// Key-value pairs for configuring an add-on.
  final pulumi.Input<Map<String, String>?>? config,

  /// Whether the add-on is enabled or not.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'config': ?config, 'enabled': enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalInput(
        map['config'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
