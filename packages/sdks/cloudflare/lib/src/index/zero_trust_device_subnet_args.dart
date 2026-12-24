// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_device_subnet_zero_trust_device_subnet_args_doc}
/// The set of arguments for ZeroTrustDeviceSubnet.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_device_subnet_zero_trust_device_subnet_args_doc}
class const ZeroTrustDeviceSubnetArgs({
  /// Cloudflare account ID
  required final pulumi.Input<String> accountId,

  /// An optional description of the subnet.
  final pulumi.Input<String?>? comment,

  /// If `true`, this is the default subnet for the account. There can only be one default subnet per account.
  final pulumi.Input<bool?>? isDefaultNetwork,

  /// A user-friendly name for the subnet.
  required final pulumi.Input<String> name,

  /// The private IPv4 or IPv6 range defining the subnet, in CIDR notation.
  required final pulumi.Input<String> network,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'comment': ?comment,
      'isDefaultNetwork': ?isDefaultNetwork,
      'name': name,
      'network': network,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      isDefaultNetwork: pulumi.decodeOptionalInput(
        map['isDefaultNetwork'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
    );
  }
}
