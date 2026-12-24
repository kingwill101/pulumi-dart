// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_virtual_machine_scale_set_network_interface_ip_configuration_public_ip_address_ip_tag.dart';

class const WindowsVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddress({
  /// The Prefix which should be used for the Domain Name Label for each Virtual Machine Instance. Azure concatenates the Domain Name Label and Virtual Machine Index to create a unique Domain Name Label for each Virtual Machine.
  final pulumi.Input<String?>? domainNameLabel,

  /// The Idle Timeout in Minutes for the Public IP Address. Possible values are in the range `4` to `32`.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// One or more `ipTag` blocks as defined above. Changing this forces a new resource to be created.
  final pulumi.Input<
    List<
      WindowsVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddressIpTag
    >?
  >?
  ipTags,

  /// The Name of the Public IP Address Configuration.
  required final pulumi.Input<String> name,

  /// The ID of the Public IP Address Prefix from where Public IP Addresses should be allocated. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This functionality is in Preview and must be opted into via `az feature register --namespace Microsoft.Network --name AllowBringYourOwnPublicIpAddress` and then `az provider register -n Microsoft.Network`.
  final pulumi.Input<String?>? publicIpPrefixId,

  /// The Internet Protocol Version which should be used for this public IP address. Possible values are `IPv4` and `IPv6`. Defaults to `IPv4`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainNameLabel': ?domainNameLabel,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'ipTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WindowsVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddressIpTag
            >,
            List<Map<String, dynamic>>
          >(
            ipTags,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddressIpTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'publicIpPrefixId': ?publicIpPrefixId,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainNameLabel: pulumi.decodeOptionalInput(
        map['domainNameLabel'],
        pulumi.decodeString,
      ),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      ipTags: pulumi.decodeOptionalInput(
        map['ipTags'],
        (value) => pulumi.decodeObjectList(
          value,
          WindowsVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddressIpTag
              .fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicIpPrefixId: pulumi.decodeOptionalInput(
        map['publicIpPrefixId'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
