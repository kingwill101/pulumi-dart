// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNetworkPolicy({
  /// Whether network policy is enabled on the cluster.
  required final pulumi.Input<bool> enabled,

  /// The selected network policy provider. Defaults to PROVIDER_UNSPECIFIED.
  final pulumi.Input<String?>? provider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'provider': ?provider};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      provider: pulumi.decodeOptionalInput(
        map['provider'],
        pulumi.decodeString,
      ),
    );
  }
}
