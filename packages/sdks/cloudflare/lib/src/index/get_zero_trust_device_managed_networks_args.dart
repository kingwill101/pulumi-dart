// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_device_managed_networks_get_zero_trust_device_managed_networks_args_doc}
/// Arguments for getZeroTrustDeviceManagedNetworks.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_device_managed_networks_get_zero_trust_device_managed_networks_args_doc}
class const GetZeroTrustDeviceManagedNetworksArgs({
  final pulumi.Input<String?>? accountId,

  /// API UUID.
  required final pulumi.Input<String> networkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'networkId': networkId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      networkId: pulumi.decodeInput(map['networkId'], pulumi.decodeString),
    );
  }
}
