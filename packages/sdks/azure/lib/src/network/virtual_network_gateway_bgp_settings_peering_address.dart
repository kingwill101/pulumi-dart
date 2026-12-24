// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNetworkGatewayBgpSettingsPeeringAddress({
  /// A list of Azure custom APIPA addresses assigned to the BGP peer of the Virtual Network Gateway.
  ///
  /// &gt; **Note:** The valid range for the reserved APIPA address in Azure Public is from `169.254.21.0` to `169.254.22.255`.
  final pulumi.Input<List<String>?>? apipaAddresses,

  /// A list of peering address assigned to the BGP peer of the Virtual Network Gateway.
  final pulumi.Input<List<String>?>? defaultAddresses,

  /// The name of the IP configuration of this Virtual Network Gateway. In case there are multiple `ipConfiguration` blocks defined, this property is **required** to specify.
  final pulumi.Input<String?>? ipConfigurationName,

  /// A list of tunnel IP addresses assigned to the BGP peer of the Virtual Network Gateway.
  final pulumi.Input<List<String>?>? tunnelIpAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apipaAddresses': ?apipaAddresses,
      'defaultAddresses': ?defaultAddresses,
      'ipConfigurationName': ?ipConfigurationName,
      'tunnelIpAddresses': ?tunnelIpAddresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apipaAddresses: pulumi.decodeOptionalInput(
        map['apipaAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultAddresses: pulumi.decodeOptionalInput(
        map['defaultAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipConfigurationName: pulumi.decodeOptionalInput(
        map['ipConfigurationName'],
        pulumi.decodeString,
      ),
      tunnelIpAddresses: pulumi.decodeOptionalInput(
        map['tunnelIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
