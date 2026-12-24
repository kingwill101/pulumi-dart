// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpnGatewayBgpSettingsInstance0BgpPeeringAddress({
  /// A list of custom BGP peering addresses to assign to this instance.
  required final pulumi.Input<List<String>> customIps,

  /// The list of default BGP peering addresses which belong to the pre-defined VPN Gateway IP configuration.
  final pulumi.Input<List<String>?>? defaultIps,

  /// The pre-defined id of VPN Gateway IP Configuration.
  final pulumi.Input<String?>? ipConfigurationId,

  /// The list of tunnel public IP addresses which belong to the pre-defined VPN Gateway IP configuration.
  final pulumi.Input<List<String>?>? tunnelIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customIps': customIps,
      'defaultIps': ?defaultIps,
      'ipConfigurationId': ?ipConfigurationId,
      'tunnelIps': ?tunnelIps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customIps: pulumi.decodeInput(
        map['customIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultIps: pulumi.decodeOptionalInput(
        map['defaultIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipConfigurationId: pulumi.decodeOptionalInput(
        map['ipConfigurationId'],
        pulumi.decodeString,
      ),
      tunnelIps: pulumi.decodeOptionalInput(
        map['tunnelIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
