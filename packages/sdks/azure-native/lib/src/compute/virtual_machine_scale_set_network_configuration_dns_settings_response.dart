// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a virtual machines scale sets network configuration's DNS settings.
class const VirtualMachineScaleSetNetworkConfigurationDnsSettingsResponse({
  /// List of DNS servers IP addresses
  final pulumi.Input<List<String>?>? dnsServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dnsServers': ?dnsServers};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
