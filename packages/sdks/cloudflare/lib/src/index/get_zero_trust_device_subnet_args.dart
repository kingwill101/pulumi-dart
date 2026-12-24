// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_device_subnet_get_zero_trust_device_subnet_args_doc}
/// Arguments for getZeroTrustDeviceSubnet.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_device_subnet_get_zero_trust_device_subnet_args_doc}
class const GetZeroTrustDeviceSubnetArgs({
  /// Cloudflare account ID
  final pulumi.Input<String?>? accountId,

  /// The UUID of the subnet.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'subnetId': subnetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
