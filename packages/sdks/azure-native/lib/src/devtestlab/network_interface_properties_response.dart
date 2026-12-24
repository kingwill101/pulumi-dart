// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'shared_public_ip_address_configuration_response.dart';

/// Properties of a network interface.
class const NetworkInterfacePropertiesResponse({
  /// The DNS name.
  final pulumi.Input<String?>? dnsName,

  /// The private IP address.
  final pulumi.Input<String?>? privateIpAddress,

  /// The public IP address.
  final pulumi.Input<String?>? publicIpAddress,

  /// The resource ID of the public IP address.
  final pulumi.Input<String?>? publicIpAddressId,

  /// The RdpAuthority property is a server DNS host name or IP address followed by the service port number for RDP (Remote Desktop Protocol).
  final pulumi.Input<String?>? rdpAuthority,

  /// The configuration for sharing a public IP address across multiple virtual machines.
  final pulumi.Input<SharedPublicIpAddressConfigurationResponse?>?
  sharedPublicIpAddressConfiguration,

  /// The SshAuthority property is a server DNS host name or IP address followed by the service port number for SSH.
  final pulumi.Input<String?>? sshAuthority,

  /// The resource ID of the sub net.
  final pulumi.Input<String?>? subnetId,

  /// The resource ID of the virtual network.
  final pulumi.Input<String?>? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsName': ?dnsName,
      'privateIpAddress': ?privateIpAddress,
      'publicIpAddress': ?publicIpAddress,
      'publicIpAddressId': ?publicIpAddressId,
      'rdpAuthority': ?rdpAuthority,
      'sharedPublicIpAddressConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SharedPublicIpAddressConfigurationResponse,
            Map<String, dynamic>
          >(sharedPublicIpAddressConfiguration, (value) => value.toMap()),
      'sshAuthority': ?sshAuthority,
      'subnetId': ?subnetId,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeOptionalInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddressId: pulumi.decodeOptionalInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      rdpAuthority: pulumi.decodeOptionalInput(
        map['rdpAuthority'],
        pulumi.decodeString,
      ),
      sharedPublicIpAddressConfiguration: pulumi.decodeOptionalObjectInput(
        map['sharedPublicIpAddressConfiguration'],
        SharedPublicIpAddressConfigurationResponse.fromMap,
      ),
      sshAuthority: pulumi.decodeOptionalInput(
        map['sshAuthority'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
