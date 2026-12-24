// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddressIpTag({
  /// The IP Tag associated with the Public IP.
  required final pulumi.Input<String> tag,

  /// The Type of IP Tag.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tag': tag, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
