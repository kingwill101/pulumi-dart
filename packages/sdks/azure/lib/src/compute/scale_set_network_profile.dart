// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_set_network_profile_dns_settings.dart';
import 'scale_set_network_profile_ip_configuration.dart';

class const ScaleSetNetworkProfile({
  /// Specifies whether to enable accelerated networking or not.
  final pulumi.Input<bool?>? acceleratedNetworking,

  /// A `dnsSettings` block as documented below.
  final pulumi.Input<ScaleSetNetworkProfileDnsSettings?>? dnsSettings,

  /// An `ipConfiguration` block as documented below.
  required final pulumi.Input<List<ScaleSetNetworkProfileIpConfiguration>>
  ipConfigurations,

  /// Whether IP forwarding is enabled on this NIC. Defaults to `false`.
  final pulumi.Input<bool?>? ipForwarding,

  /// Specifies the name of the network interface configuration.
  required final pulumi.Input<String> name,

  /// Specifies the identifier for the network security group.
  final pulumi.Input<String?>? networkSecurityGroupId,

  /// Indicates whether network interfaces created from the network interface configuration will be the primary NIC of the VM.
  required final pulumi.Input<bool> primary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratedNetworking': ?acceleratedNetworking,
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleSetNetworkProfileDnsSettings,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<ScaleSetNetworkProfileIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ScaleSetNetworkProfileIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipForwarding': ?ipForwarding,
      'name': name,
      'networkSecurityGroupId': ?networkSecurityGroupId,
      'primary': primary,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratedNetworking: pulumi.decodeOptionalInput(
        map['acceleratedNetworking'],
        pulumi.decodeBool,
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        ScaleSetNetworkProfileDnsSettings.fromMap,
      ),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ScaleSetNetworkProfileIpConfiguration.fromMap,
        ),
      ),
      ipForwarding: pulumi.decodeOptionalInput(
        map['ipForwarding'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkSecurityGroupId: pulumi.decodeOptionalInput(
        map['networkSecurityGroupId'],
        pulumi.decodeString,
      ),
      primary: pulumi.decodeInput(map['primary'], pulumi.decodeBool),
    );
  }
}
